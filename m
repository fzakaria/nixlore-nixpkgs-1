From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Fri, 18 Apr 2025 15:37:12 +0000
Message-ID: <399775.patch.43ceb8c36613@nixpkgs.nixlore.dev>
In-Reply-To: <399775@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775/commits/43ceb8c366139bbc1feaa9de4b8d8b8421f339c5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/fetch-cargo-vendor-util.py           | 533 ++++++++++++------
 1 file changed, 354 insertions(+), 179 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 825f07b175ee..5eaef6702e43 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -1,46 +1,203 @@
 import functools
 import hashlib
 import json
-import multiprocessing as mp
+import os
 import re
 import shutil
 import subprocess
 import sys
+import tempfile
 import tomllib
+from concurrent.futures import FIRST_EXCEPTION, Future, ThreadPoolExecutor, wait
+from dataclasses import dataclass, field
 from os.path import islink, realpath
 from pathlib import Path
-from typing import Any, TypedDict, cast
+from typing import Any, cast
 from urllib.parse import unquote
 
 import requests
 import tomli_w
 from requests.adapters import HTTPAdapter, Retry
 
+# Constants for controlling how the crates are downloaded from the registries via `requests`
+# These do not affect the fetching of git dependencies
+MAX_WORKERS = min(5, os.cpu_count() or 1)  # number of workers in the ThreadPoolExecutor
+CONNECT_TIMEOUT = 2  # max seconds for establishing initial connection
+READ_TIMEOUT = 10  # max seconds between receiving data packets
+TIMEOUT = (CONNECT_TIMEOUT, READ_TIMEOUT)
+RETRY_COUNT = 3  # number of retries for fetching an url
+BACKOFF_FACTOR = 0.5  # seconds to wait between retries (gets multiplied by 2 after every retry)
+
+# If for some reason our custom User-Agent value starts getting rejected, we could
+# set the User-Agent to the value that cargo uses, e.g.: "cargo/1.95.0 (f2d3ce0bd 2026-03-21)"
+USER_AGENT = "nixpkgs-fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"
+
 eprint = functools.partial(print, file=sys.stderr)
 
 
-def load_toml(path: Path) -> dict[str, Any]:
-    with open(path, "rb") as f:
-        return tomllib.load(f)
+@dataclass
+class RegistrySource:
+    raw: str
+    url: str
+    is_sparse: bool
+    ind: int = field(init=False)
+
+
+@dataclass
+class RegistryPackage:
+    name: str
+    version: str
+    source: RegistrySource
+    checksum: str
+
+
+GIT_SOURCE_REGEX = re.compile(r"git\+(?P<url>[^?]+)(\?(?P<type>rev|tag|branch)=(?P<value>.*))?#(?P<git_sha_rev>.*)")
+
+
+@dataclass
+class GitSource:
+    raw: str
+    url: str
+    type: str | None
+    value: str | None
+    git_sha_rev: str
+    ind: int = field(init=False)
+
+
+@dataclass
+class GitPackage:
+    name: str
+    version: str
+    source: GitSource
+
+
+Source = RegistrySource | GitSource
+Package = RegistryPackage | GitPackage
+
+
+@dataclass
+class Lockfile:
+    version: int
+    sources: list[Source]
+    packages: list[Package]
+
+
+def parse_git_source(raw_source: str, lockfile_version: int) -> GitSource:
+    match = GIT_SOURCE_REGEX.match(raw_source)
+    if match is None:
+        raise Exception(f"Unable to process git source: {raw_source}.")
+
+    parsed_dict = match.groupdict(default=None)
+    url = cast(str, parsed_dict["url"])
+    git_sha_rev = cast(str, parsed_dict["git_sha_rev"])
+
+    source = GitSource(raw_source, url, parsed_dict["type"], parsed_dict["value"], git_sha_rev)
+
+    # the source URL is URL-encoded in lockfile_version >=4
+    # since we just used regex to parse it we have to manually decode the escaped branch/tag name
+    if lockfile_version >= 4 and source.value is not None:
+        source.value = unquote(source.value)
+
+    return source
+
+
+def parse_source(raw_source: str, lockfile_version: int) -> Source:
+    if raw_source.startswith("git+"):
+        return parse_git_source(raw_source, lockfile_version)
+    elif raw_source.startswith("registry+"):
+        return RegistrySource(raw=raw_source, url=raw_source[9:], is_sparse=False)
+    elif raw_source.startswith("sparse+"):
+        return RegistrySource(raw=raw_source, url=raw_source[7:].rstrip("/"), is_sparse=True)
+    raise Exception(f"Cannot process source: {raw_source}")
+
+
+def load_lockfile(path: Path) -> Lockfile:
+    with path.open("rb") as f:
+        cargo_lock_toml = tomllib.load(f)
+
+    # The `version` key missing means either lockfile v1 or v2. We assume v2 for now.
+    lockfile_version = cargo_lock_toml.get("version", 2)
+
+    raw_packages: list[dict[str, str]] = cargo_lock_toml["package"]
+
+    sources: list[Source] = []
+    raw_source_to_source: dict[str, Source] = {}
+
+    # we'll mark every source with an index in order of appearance
+    # both git and registry sources have a different incrementing index
+    # we reserve registry index 0 for both of the default crates-io registries
+
+    for raw_source in ["registry+https://github.com/rust-lang/crates.io-index", "sparse+https://index.crates.io/"]:
+        source = parse_source(raw_source, lockfile_version)
+        source.ind = 0
+        sources.append(source)
+        raw_source_to_source[source.raw] = source
+
+    next_registry_ind = 1
+    next_git_ind = 0
+
+    git_selector_tuple_to_git_ind: dict[tuple[str, str | None, str | None], int] = {}
+
+    for raw_pkg in raw_packages:
+        raw_source = raw_pkg.get("source", None)
+        if raw_source is None:  # Skip local dependencies
+            continue
+        if raw_source in raw_source_to_source:
+            continue
+
+        source = parse_source(raw_source, lockfile_version)
+        match source:
+            case RegistrySource():
+                source.ind = next_registry_ind
+                next_registry_ind += 1
+            case GitSource():
+                # git sources may get the same `ind` value if their selectors match
+                tup = (source.url, source.type, source.value)
+                if tup not in git_selector_tuple_to_git_ind:
+                    git_selector_tuple_to_git_ind[tup] = next_git_ind
+                    next_git_ind += 1
+                source.ind = git_selector_tuple_to_git_ind[tup]
+
+        sources.append(source)
+        raw_source_to_source[source.raw] = source
+
+    packages: list[Package] = []
+
+    for raw_pkg in raw_packages:
+        name = raw_pkg["name"]
+        version = raw_pkg["version"]
+        raw_source = raw_pkg.get("source", None)
+        if raw_source is None:  # Skip local dependencies
+            continue
+        source = raw_source_to_source[raw_source]
+
+        match source:
+            case RegistrySource():
+                checksum = raw_pkg.get("checksum", None)
 
+                # lockfile v1 has the checksum values in a separate metadata table
+                if checksum is None:
+                    lockfile_version = 1
+                    checksum_key = f"checksum {name} {version} ({source.raw})"
+                    checksum = cargo_lock_toml["metadata"][checksum_key]
 
-def get_lockfile_version(cargo_lock_toml: dict[str, Any]) -> int:
-    # lockfile v1 and v2 don't have the `version` key, so assume v2
-    version = cargo_lock_toml.get("version", 2)
+                pkg = RegistryPackage(name, version, source, checksum)
+            case GitSource():
+                pkg = GitPackage(name, version, source)
 
-    # TODO: add logic for differentiating between v1 and v2
+        packages.append(pkg)
 
-    return version
+    return Lockfile(lockfile_version, sources, packages)
 
 
 def create_http_session() -> requests.Session:
     retries = Retry(
-        total=5,
-        backoff_factor=0.5,
+        total=RETRY_COUNT,
+        backoff_factor=BACKOFF_FACTOR,
         status_forcelist=[500, 502, 503, 504]
     )
     session = requests.Session()
-    session.headers["User-Agent"] = "nixpkgs-fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"
+    session.headers["User-Agent"] = USER_AGENT
     session.mount('http://', HTTPAdapter(max_retries=retries))
     session.mount('https://', HTTPAdapter(max_retries=retries))
     return session
@@ -48,10 +205,9 @@ def create_http_session() -> requests.Session:
 
 def download_file_with_checksum(session: requests.Session, url: str, destination_path: Path) -> str:
     sha256_hash = hashlib.sha256()
-    with session.get(url, stream=True) as response:
-        if not response.ok:
-            raise Exception(f"Failed to fetch file from {url}. Status code: {response.status_code}")
-        with open(destination_path, "wb") as file:
+    with session.get(url, stream=True, timeout=TIMEOUT) as response:
+        response.raise_for_status()
+        with destination_path.open("wb") as file:
             for chunk in response.iter_content(1024):  # Download in chunks
                 if chunk:  # Filter out keep-alive chunks
                     file.write(chunk)
@@ -62,112 +218,153 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
     return checksum
 
 
-def get_download_url_for_tarball(pkg: dict[str, Any]) -> str:
-    # TODO: support other registries
-    #       maybe fetch config.json from the registry root and get the dl key
-    #       See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
-    if pkg["source"] != "registry+https://github.com/rust-lang/crates.io-index":
-        raise Exception("Only the default crates.io registry is supported.")
+# Fetch the config.json file and get the .dl key from it
+# See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
+def fetch_dl_for_registry_source(source: RegistrySource, session: requests.Session) -> str:
+    # We hardcode the .dl value for crates-io registries to avoid having to clone the git repo, saving a few seconds
+    if source.ind == 0:
+        return "https://static.crates.io/crates"
+
+    eprint(f'Fetching .dl value for registry "{source.url}"')
+    if source.is_sparse:
+        url = source.url + "/config.json"
+
+        # https://doc.rust-lang.org/cargo/reference/registry-web-api.html#web-api
+        headers = {
+            "Content-Type": "application/json",
+            "Accept": "application/json",
+        }
+
+        with session.get(url, headers=headers, timeout=TIMEOUT) as response:
+            response.raise_for_status()
+            registry_config: dict[str, str] = response.json()
+    else:
+        tmp_dir = Path(tempfile.mkdtemp())
+        # use spare-checkout to only get the config.json file from the registry's git repo
+        # --quiet is deliberately not used to be able to debug if something goes wrong
+        cmd = ["nix-prefetch-git", "--builder", "--url", source.url, "--rev", "HEAD", "--sparse-checkout", "config.json", "--out", str(tmp_dir)]
+        subprocess.check_output(cmd)
+        with (tmp_dir / "config.json").open("rb") as f:
+            registry_config: dict[str, str] = json.load(f)
+
+    dl = registry_config["dl"]
 
-    # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
-    # rate limit on the API servers.
-    return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
+    auth_required = registry_config.get("auth-required", False)
+    if auth_required:
+        raise Exception(f'Registry "{source.url}" requires authentication, but it is not yet implemented!')
 
+    return dl
 
-def download_tarball(session: requests.Session, pkg: dict[str, Any], out_dir: Path) -> None:
 
-    url = get_download_url_for_tarball(pkg)
-    filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
+# See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-files
+def name_to_prefix(name: str) -> str:
+    nl = len(name)
+    if nl <= 2:
+        return str(nl)
+    if nl == 3:
+        return "3/" + name[0]
+    return name[0:2] + "/" + name[2:4]
 
-    # TODO: allow legacy checksum specification, see importCargoLock for example
-    #       also, don't forget about the other usage of the checksum
-    expected_checksum = pkg["checksum"]
 
-    tarball_out_dir = out_dir / "tarballs" / filename
-    eprint(f"Fetching {url} -> tarballs/{filename}")
+# See: https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
+def make_download_url_for_tarball(pkg: RegistryPackage, dl: str) -> str:
+    # Assume default substitutions if no substitutions are specified
+    url = dl if "}" in dl else dl + "/{crate}/{version}/download"
 
-    calculated_checksum = download_file_with_checksum(session, url, tarball_out_dir)
+    prefix = name_to_prefix(pkg.name)
+    url = url.replace("{crate}", pkg.name)
+    url = url.replace("{version}", pkg.version)
+    url = url.replace("{prefix}", prefix)
+    url = url.replace("{lowerprefix}", prefix.lower())
+    url = url.replace("{sha256-checksum}", pkg.checksum)
+    return url
+
+
+def download_crate_tarball(session: requests.Session, url: str, out_path: Path, expected_checksum: str) -> None:
+    out_path.parent.mkdir(parents=True, exist_ok=True)
+
+    eprint(f"Fetching {url} -> {out_path}")
+    calculated_checksum = download_file_with_checksum(session, url, out_path)
 
     if calculated_checksum != expected_checksum:
         raise Exception(f"Hash mismatch! File fetched from {url} had checksum {calculated_checksum}, expected {expected_checksum}.")
 
 
 def download_git_tree(url: str, git_sha_rev: str, out_dir: Path) -> None:
-
     tree_out_dir = out_dir / "git" / git_sha_rev
+
+    # This could happen if different selectors point to the same git_sha_rev
+    if tree_out_dir.exists():
+        eprint(f"Skipping fetching {url}#{git_sha_rev} as it has already been downloaded")
+        return
+
+    tree_out_dir.mkdir(parents=True)
+
     eprint(f"Fetching {url}#{git_sha_rev} -> git/{git_sha_rev}")
 
     cmd = ["nix-prefetch-git", "--builder", "--quiet", "--fetch-submodules", "--url", url, "--rev", git_sha_rev, "--out", str(tree_out_dir)]
     subprocess.check_output(cmd)
 
 
-GIT_SOURCE_REGEX = re.compile("git\\+(?P<url>[^?]+)(\\?(?P<type>rev|tag|branch)=(?P<value>.*))?#(?P<git_sha_rev>.*)")
-
-
-class GitSourceInfo(TypedDict):
-    url: str
-    type: str | None
-    value: str | None
-    git_sha_rev: str
+def make_tarball_relpath(pkg: RegistryPackage) -> Path:
+    # Instead of .tar.gz we could have used the .crate extension
+    # But we keep using .tar.gz for backwards compat
+    filename = f'{pkg.name}-{pkg.version}.tar.gz'
 
+    # For backwards compat, all crates.io crates (where source.ind == 0)
+    # are stored directly in tarballs/
+    # Crates from other registries are stored in tarballs/registry-{ind}/
+    if pkg.source.ind == 0:
+        reldir = Path("tarballs")
+    else:
+        reldir = Path("tarballs") / f"registry-{pkg.source.ind}"
 
-def parse_git_source(source: str, lockfile_version: int) -> GitSourceInfo:
-    match = GIT_SOURCE_REGEX.match(source)
-    if match is None:
-        raise Exception(f"Unable to process git source: {source}.")
+    return reldir / filename
 
-    source_info = cast(GitSourceInfo, match.groupdict(default=None))
 
-    # the source URL is URL-encoded in lockfile_version >=4
-    # since we just used regex to parse it we have to manually decode the escaped branch/tag name
-    if lockfile_version >= 4 and source_info["value"] is not None:
-        source_info["value"] = unquote(source_info["value"])
+def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
+    lockfile = load_lockfile(lockfile_path)
 
-    return source_info
+    out_dir.mkdir(exist_ok=True)
+    shutil.copy(lockfile_path, out_dir / "Cargo.lock")
 
+    git_sources = [source for source in lockfile.sources if isinstance(source, GitSource)]
+    registry_sources = [source for source in lockfile.sources if isinstance(source, RegistrySource)]
+    registry_packages = [pkg for pkg in lockfile.packages if isinstance(pkg, RegistryPackage)]
 
-def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
-    cargo_lock_toml = load_toml(lockfile_path)
-    lockfile_version = get_lockfile_version(cargo_lock_toml)
+    # We fetch git trees sequentially because fetching concurrently seemed to cause flaky behaviour
+    for source in git_sources:
+        download_git_tree(source.url, source.git_sha_rev, out_dir)
 
-    git_packages: list[dict[str, Any]] = []
-    registry_packages: list[dict[str, Any]] = []
+    session = create_http_session()
 
-    for pkg in cargo_lock_toml["package"]:
-        # ignore local dependenices
-        if "source" not in pkg.keys():
-            eprint(f"Skipping local dependency: {pkg["name"]}")
-            continue
-        source = pkg["source"]
+    raw_registry_source_to_dl: dict[str, str] = {}
+    for source in registry_sources:
+        dl = fetch_dl_for_registry_source(source, session)
+        eprint(f'Using .dl value of "{dl}" for registry "{source.raw}"')
+        raw_registry_source_to_dl[source.raw] = dl
 
-        if source.startswith("git+"):
-            git_packages.append(pkg)
-        elif source.startswith("registry+"):
-            registry_packages.append(pkg)
-        else:
-            raise Exception(f"Can't process source: {source}.")
+    eprint(f"Downloading crate tarballs with {MAX_WORKERS} workers...")
+    with ThreadPoolExecutor(max_workers=MAX_WORKERS) as executor:
+        futures: list[Future[None]] = []
 
-    git_sha_rev_to_url: dict[str, str] = {}
-    for pkg in git_packages:
-        source_info = parse_git_source(pkg["source"], lockfile_version)
-        git_sha_rev_to_url[source_info["git_sha_rev"]] = source_info["url"]
+        for pkg in registry_packages:
+            dl = raw_registry_source_to_dl[pkg.source.raw]
+            url = make_download_url_for_tarball(pkg, dl)
 
-    out_dir.mkdir(exist_ok=True)
-    shutil.copy(lockfile_path, out_dir / "Cargo.lock")
+            out_path = out_dir / make_tarball_relpath(pkg)
 
-    # fetch git trees sequentially, since fetching concurrently leads to flaky behaviour
-    if len(git_packages) != 0:
-        (out_dir / "git").mkdir()
-        for git_sha_rev, url in git_sha_rev_to_url.items():
-            download_git_tree(url, git_sha_rev, out_dir)
+            future = executor.submit(download_crate_tarball, session, url, out_path, pkg.checksum)
+            futures.append(future)
 
-    # run tarball download jobs in parallel, with at most 5 concurrent download jobs
-    with mp.Pool(min(5, mp.cpu_count())) as pool:
-        if len(registry_packages) != 0:
-            (out_dir / "tarballs").mkdir()
-            session = create_http_session()
-            tarball_args_gen = ((session, pkg, out_dir) for pkg in registry_packages)
-            pool.starmap(download_tarball, tarball_args_gen)
+        # fail early if a worker raises an exception
+        done, _ = wait(futures, return_when=FIRST_EXCEPTION)
+        for f in done:
+            e = f.exception()
+            if e is None:
+                continue
+            executor.shutdown(cancel_futures=True)
+            raise Exception(f"Failed to download tarball: {e}")
 
 
 def get_manifest_metadata(manifest_path: Path) -> dict[str, Any]:
@@ -244,8 +441,7 @@ def copy_and_patch_git_crate_subtree(git_tree: Path, crate_name: str, crate_out_
     shutil.copytree(crate_tree, crate_out_dir, ignore=ignore_func)
     crate_out_dir.chmod(0o755)
 
-    with open(crate_manifest_path, "r") as f:
-        manifest_data = f.read()
+    manifest_data = crate_manifest_path.read_text()
 
     if "workspace" in manifest_data:
         crate_manifest_metadata = get_manifest_metadata(crate_manifest_path)
@@ -268,16 +464,16 @@ def extract_crate_tarball_contents(tarball_path: Path, crate_out_dir: Path) -> N
     subprocess.check_output(cmd)
 
 
-def make_git_source_selector(source_info: GitSourceInfo) -> dict[str, str]:
+def make_git_source_selector(source: GitSource) -> dict[str, str]:
     selector = {}
-    selector["git"] = source_info["url"]
-    if source_info["type"] is not None:
-        selector[source_info["type"]] = source_info["value"]
+    selector["git"] = source.url
+    if source.type is not None:
+        selector[source.type] = source.value
     return selector
 
 
-def make_registry_source_selector(source: str) -> dict[str, str]:
-    registry = source[9:] if source.startswith("registry+") else source
+def make_registry_source_selector(source: RegistrySource) -> dict[str, str]:
+    registry = source.raw if source.is_sparse else source.url
     selector = {}
     selector["registry"] = registry
     return selector
@@ -288,14 +484,9 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
     out_dir.mkdir(exist_ok=True)
     shutil.copy(lockfile_path, out_dir / "Cargo.lock")
 
-    cargo_lock_toml = load_toml(lockfile_path)
-    lockfile_version = get_lockfile_version(cargo_lock_toml)
+    lockfile = load_lockfile(lockfile_path)
 
-    source_to_ind: dict[str, str] = {}
-    selector_to_ind: dict[tuple, str] = {}
     source_config = {}
-    next_registry_ind = 0
-    next_git_ind = 0
 
     def add_source_replacement(
         orig_key: str,
@@ -308,112 +499,96 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
         source_config[orig_key] = orig_selector
         source_config[orig_key]["replace-with"] = vendored_key
 
-    # we reserve registry index 0 for crates-io
-    source_to_ind["registry+https://github.com/rust-lang/crates.io-index"] = "registry-0"
-    source_to_ind["sparse+https://index.crates.io/"] = "registry-0"
     add_source_replacement(
         orig_key="crates-io",
         orig_selector={},  # there is an internal selector defined for the `crates-io` source
         vendored_key="vendored-source-registry-0",
         vendored_dir="@vendor@/source-registry-0"
     )
-    next_registry_ind += 1
 
-    for pkg in cargo_lock_toml["package"]:
-        # ignore local dependencies
-        if "source" not in pkg.keys():
-            continue
-        source: str = pkg["source"]
-        if source in source_to_ind:
-            continue
+    processed_git_inds = set()
 
-        if source.startswith("git+"):
-            source_info = parse_git_source(source, lockfile_version)
-            selector = make_git_source_selector(source_info)
-            selector_key = (source_info["url"], source_info["type"], source_info["value"])
-            if selector_key in selector_to_ind:
-                ind = selector_to_ind[selector_key]
-            else:
-                ind = f"git-{next_git_ind}"
-                next_git_ind += 1
-                selector_to_ind[selector_key] = ind
+    for source in lockfile.sources:
+        match source:
+            case RegistrySource():
+                if source.ind == 0:  # crates-io already handled separately above
+                    continue
                 add_source_replacement(
-                    orig_key=f"original-source-{ind}",
-                    orig_selector=selector,
-                    vendored_key=f"vendored-source-{ind}",
-                    vendored_dir=f"@vendor@/source-{ind}"
+                    orig_key=f"original-source-registry-{source.ind}",
+                    orig_selector=make_registry_source_selector(source),
+                    vendored_key=f"vendored-source-registry-{source.ind}",
+                    vendored_dir=f"@vendor@/source-registry-{source.ind}"
+                )
+            case GitSource():
+                # In some cases multiple git sources can have the same selector, thus the same git ind
+                # but source replacements can't be made for the same selector multiple times
+                if source.ind in processed_git_inds:
+                    continue
+                processed_git_inds.add(source.ind)
+
+                add_source_replacement(
+                    orig_key=f"original-source-git-{source.ind}",
+                    orig_selector=make_git_source_selector(source),
+                    vendored_key=f"vendored-source-git-{source.ind}",
+                    vendored_dir=f"@vendor@/source-git-{source.ind}"
                 )
-        elif source.startswith("registry+") or source.startswith("sparse+"):
-            ind = f"registry-{next_registry_ind}"
-            next_registry_ind += 1
-            selector = make_registry_source_selector(source)
-            add_source_replacement(
-                orig_key=f"original-source-{ind}",
-                orig_selector=selector,
-                vendored_key=f"vendored-source-{ind}",
-                vendored_dir=f"@vendor@/source-{ind}"
-            )
-        else:
-            raise Exception(f"Can't process source: {source}.")
-
-        source_to_ind[source] = ind
 
     config_path = out_dir / ".cargo" / "config.toml"
     config_path.parent.mkdir()
 
-    with open(config_path, "wb") as config_file:
+    with config_path.open("wb") as config_file:
         tomli_w.dump({"source": source_config}, config_file)
 
-    for pkg in cargo_lock_toml["package"]:
-
-        # ignore local dependenices
-        if "source" not in pkg.keys():
-            continue
-
-        source: str = pkg["source"]
-        source_ind = source_to_ind[source]
-        crate_dir_name = f"{pkg["name"]}-{pkg["version"]}"
-        source_dir_name = f"source-{source_ind}"
-        crate_out_dir = out_dir / source_dir_name / crate_dir_name
-        crate_out_dir.parent.mkdir(exist_ok=True)
-
-        if source.startswith("git+"):
-
-            source_info = parse_git_source(source, lockfile_version)
-
-            git_sha_rev = source_info["git_sha_rev"]
-            git_tree = vendor_staging_dir / "git" / git_sha_rev
+    for pkg in lockfile.packages:
+        match pkg:
+            case RegistryPackage():
+                crate_out_dir = out_dir / f"source-registry-{pkg.source.ind}" / f"{pkg.name}-{pkg.version}"
+                crate_out_dir.parent.mkdir(exist_ok=True)
 
-            copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
+                tarball_path = vendor_staging_dir / make_tarball_relpath(pkg)
 
-            # git based crates allow having no checksum information
-            with open(crate_out_dir / ".cargo-checksum.json", "w") as f:
-                json.dump({"files": {}}, f)
+                extract_crate_tarball_contents(tarball_path, crate_out_dir)
 
-        elif source.startswith("registry+") or source.startswith("sparse+"):
-            filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
+                # non-git based crates need the package checksum at minimum
+                with (crate_out_dir / ".cargo-checksum.json").open("w") as f:
+                    json.dump({"files": {}, "package": pkg.checksum}, f)
 
-            # TODO: change this when non-crates-io registries are supported
-            dir_name = "tarballs"
+            case GitPackage():
+                crate_out_dir = out_dir / f"source-git-{pkg.source.ind}" / f"{pkg.name}-{pkg.version}"
+                crate_out_dir.parent.mkdir(exist_ok=True)
 
-            tarball_path = vendor_staging_dir / dir_name / filename
+                if crate_out_dir.exists():
+                    raise Exception(
+                        f"{crate_out_dir} already exists!\n"
+                        "This likely due to multiple packages having the same name, version and git selector, but not the same locked git revision\n"
+                        "As a workaround, change all conflicting packages to have different git selectors\n"
+                        "e.g. specifying an exact rev=<hash> selector for each affected package in both Cargo.toml and Cargo.lock\n"
+                        "If it is not possible or difficult to do so (e.g. it's a transient dependency), as a hack, you could also consider keeping\n"
+                        "the package with the most up-to-date revision and removing all other duplicated entries from Cargo.lock"
+                    )
 
-            extract_crate_tarball_contents(tarball_path, crate_out_dir)
+                git_sha_rev = pkg.source.git_sha_rev
+                git_tree = vendor_staging_dir / "git" / git_sha_rev
 
-            # non-git based crates need the package checksum at minimum
-            with open(crate_out_dir / ".cargo-checksum.json", "w") as f:
-                json.dump({"files": {}, "package": pkg["checksum"]}, f)
+                copy_and_patch_git_crate_subtree(git_tree, pkg.name, crate_out_dir)
 
-        else:
-            raise Exception(f"Can't process source: {source}.")
+                # git based crates allow having no checksum information
+                with (crate_out_dir / ".cargo-checksum.json").open("w") as f:
+                    json.dump({"files": {}}, f)
 
 
 def main() -> None:
     subcommand = sys.argv[1]
 
     subcommand_func_dict = {
-        "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
-        "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
+        "create-vendor-staging": lambda: create_vendor_staging(
+            lockfile_path=Path(sys.argv[2]),
+            out_dir=Path(sys.argv[3])
+        ),
+        "create-vendor": lambda: create_vendor(
+            vendor_staging_dir=Path(sys.argv[2]),
+            out_dir=Path(sys.argv[3])
+        )
     }
 
     subcommand_func = subcommand_func_dict.get(subcommand)
