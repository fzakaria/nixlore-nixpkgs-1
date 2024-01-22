From: "Junji Hashimoto" <junji.hashimoto@gree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.fetchCargoVendor: Support 'cargo-vendor --no-merge-sources' feature
Date: Mon, 22 Jan 2024 05:54:19 +0000
Message-ID: <282798.patch.60fe18631367@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798/commits/60fe186313677e8dbf04f917a2b4c3d984be4efd
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index bb70a559fe96..c570e3684c75 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -224,6 +224,7 @@ def extract_crate_tarball_contents(tarball_path: Path, crate_out_dir: Path) -> N
 def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
     lockfile_path = vendor_staging_dir / "Cargo.lock"
     out_dir.mkdir(exist_ok=True)
+    (out_dir / "registry").mkdir(exist_ok=True)
     shutil.copy(lockfile_path, out_dir / "Cargo.lock")
 
     cargo_lock_toml = load_toml(lockfile_path)
@@ -231,7 +232,7 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
 
     config_lines = [
         '[source.vendored-sources]',
-        'directory = "@vendor@"',
+        'directory = "@vendor@/registry"',
         '[source.crates-io]',
         'replace-with = "vendored-sources"',
     ]
@@ -246,7 +247,6 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
         source: str = pkg["source"]
 
         dir_name = f"{pkg["name"]}-{pkg["version"]}"
-        crate_out_dir = out_dir / dir_name
 
         if source.startswith("git+"):
 
@@ -254,6 +254,8 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
 
             git_sha_rev = source_info["git_sha_rev"]
             git_tree = vendor_staging_dir / "git" / git_sha_rev
+            (out_dir / f"git-{git_sha_rev}").mkdir(exist_ok=True)
+            crate_out_dir = out_dir / f"git-{git_sha_rev}" / dir_name
 
             copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
 
@@ -272,10 +274,13 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
             config_lines.append(f'git = "{source_info["url"]}"')
             if source_info["type"] is not None:
                 config_lines.append(f'{source_info["type"]} = "{source_info["value"]}"')
-            config_lines.append('replace-with = "vendored-sources"')
+            config_lines.append(f'replace-with = "vendored-sources-git-{git_sha_rev}"')
+            config_lines.append(f'[source.vendored-sources-git-{git_sha_rev}]')
+            config_lines.append(f'directory = "@vendor@/git-{git_sha_rev}"')
 
         elif source.startswith("registry+"):
 
+            crate_out_dir = out_dir / "registry" / dir_name
             filename = f"{pkg["name"]}-{pkg["version"]}.tar.gz"
             tarball_path = vendor_staging_dir / "tarballs" / filename
 
