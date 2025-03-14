From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/zitadel: buf resiliency & update script
Date: Fri, 14 Mar 2025 05:53:06 +0000
Message-ID: <389737.patch.9680c4320636@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737/commits/9680c43206362a6135e63d69252772f1a339991a
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is a write-up on the current state of covering *buf* in nixpkgs, in relation to the zitadel package which was intended for a comment in a PR originally, however since this commit implements one of the approaches we may as well discuss it as part of the PR.
Please note that I am not an expert in zitadel, protobuf, golang, Nix, and especially not buf.build or buf in general, so many grains of salt adviced.

This solution has opted for *pointing to buf export data*, which requires that a bunch of hashes from FODs get precomputed.
Because the FOD is a derivation (three of them actually) with a command that actually runs, this is not trivial.
However the script also covers the repo itself by checking GitHub for updates, yarn, the protobuf dependencies, and since it is the only FOD hash left also the go modules.
The repo and yarn work with the usual pre-fetchers.
Protobuf by running the buf commands with modified cache dir (so as to not bother anyone with extra files lying around).
And the go modules, by virtue of being the only thing left, can be resolved by trying to build the package with lib.fakeHash and getting the FOD error and parsing that.

buf building
============

Let's start by describing the problem, our prior approach, and its issues.
The problem is relatively simple, we need to build the protobuf specs and get bindings for them, however those specs depend on other specs, and the only reference we have is to an online service which gives us artifacts.
So since we don't have the source repositories for any of this we have to make do by fetching the artifacts in an FOD (to allow us network access for fetching it) using upstream tooling.
The approach has the issue of the FOD being dependent on the upstream tooling which on version change occasionally changes its output and therefore the FOD hash.

Based on this a change can mean several possible things, which can roughly be classified by how the build is changed.
Since many of those approaches have obstacles that are the same for each subset there is a context section further down so I don't have to explain the same thing multiple times.
Terms described in the context have *emphasis*.

same build, extending the fetch
-------------------------------

fetchtarball
^^^^^^^^^^^^

Since the dependency is based on the *BSR commit* we could include that commit in a fetcher much like we include git revs.
If we had a deterministic fetcher which could fetch the *BSR commit* (or rather its output), then we would not depend on *buf*, and therefore not be affected by its version changes as part of the FOD.
The build process would then be separate but offline, thus not an FOD, so a version change in *buf* would also cause a rebuild of the bindings and package.

However *buf.build* has apparently [disabled (or broken) their tar export with the examples on their docs not working](https://buf.build/docs/bsr/module/export/#export-with-curl) as far as I can tell.
This means we cannot use a tarball fetcher.

BUF_CACHE_DIR
^^^^^^^^^^^^^

By keeping the build exactly the same but running part of it (`buf dep graph`) beforehand to fetch all dependencies, FODing the cache, and reinjecting it into the build, we can remove the FOD from the actual build.
However testing *nixos-24.11* vs. *master* nixpkgs *buf*, the cache dir shows differences (newer version creates an empty folder for plugins), which means we're back to the point where we depend on *buf* versions for the output of an *FOD*, which on *buf* updates can cause hash mismatches.
The only difference is that now we're hashing internals instead of output-related data, which might prove more stable, but can also change without notice (e.g. in a patch version) so even small updates can cause this.
Prebuilding the cache dir ourselves doesn't seem quite feasible since it includes a plethora of extra files including YAML files generated from build metadata.

naive buf export
^^^^^^^^^^^^^^^^

*buf* has an export subcommand which fetches the build artifacts and outputs them in an output directory.
Since this includes only the built output of what is part of the secure hash of the *BSR commit*, it will most likely not change in between *buf* versions.
The problem here lies with integrating it into the build since we cannot point *buf* at the directory and say "go" without modifying the build files significantly.

changing the build
------------------

pointing to buf export data
^^^^^^^^^^^^^^^^^^^^^^^^^^^

If we used the naive *buf* export approach from above, we'd have to somehow point *buf* at the new data.
Unfortunately the *buf.yaml* is structured in a way that we cannot easily replace those paths since zitadel uses the v1 version and the "deps" key which only accepts a *BSR* reference and nothing else (no path, no git repo, no nothing).
Moving the import of that data elsewhere would require changes to the yaml files which is quite hacky tbh.
Especially since we're now pulling in already built protobuf files vs. the original source repositories.
Luckily protobuf itself has an import system which accomodates files lying around in directories, that's how it usually works without *buf*.
By simply copying the prefetched directories over and erasing the deps from the *buf.yaml* as well as *buf.lock* and instead adding them to the buf.work.yaml which lists the project-wide directories to be built we can shorten out every *buf* logic pertaining to those files and treat them as natural protobuf files.
It still involves wild hacking around in *buf* configuration, however the code pulls from the repository itself.
As long as upstream doesn't introduce any indirect dependencies this should continue to work indefinitely.

source code all the way down
----------------------------

Instead of fetching the build artifacts, which are the thing fetched online, we could try and fetch the sources of the dependencies.
This has multiple issues explored in the next few sections.

getting the source repository
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

First of all we would have to get the source repositories, in case upstream ever changes these.
These are technically easily guessable (replace *buf.build* with github.com works for most of them, but I wouldn't feel comfortable with that.

Since we're already in "update script" territory we could also ask the upstream API about what the *BSR commit* was built from.
Now the API there seems to be protobuf over gRPC only, which makes it a bit unwieldy in a shell script (compared to god ol' curl&jq), however *buf* comes with a curl subcommand which allows us to get JSON from that API relatively cleanly.
The only part of the API which is public yet is the reflection API which is entirely irrelevant to us.
However since this API is used by *buf*, we can just use `--debug` and have a look.
Easy enough we get access to `buf.build/buf.registry.module.v1.CommitService/GetCommits` and can fetch [*BSR commit* information which includes [a source control reference](https://buf.build/bufbuild/registry/docs/main:buf.registry.module.v1#buf.registry.module.v1.Commit).
Well, an optional one, which isn't present for the one dependency I tested with, so that's a dead end.

fetching the source
^^^^^^^^^^^^^^^^^^^

So if we went that way, a mix of hardcoding and guessing URLs it is?

So if we assume we get all the sources in a JSON file in the nixpkgs repo that can be updated with an update script we're set to pull those dependencies and build them.
The easy YAML path would be to include the git repo in the sources from where it pulls, but that leads us back to *buf* accessing the network.
Fetching them outside and passing them into the build as paths it is.
This is probably possible with some extensive yq-go hackery.

building the source
^^^^^^^^^^^^^^^^^^^

Assuming we have a fully local *buf.yaml*, we can start building.
Or can we?
Well, given that zitadel only has three deps which AFAIK are all standalone with no further deps, that'd work out, but as soon as that changes we're met with recursive dependency resolution.
So let's assume we're fine, either because we implemented the recursive resolution in the update script or because we assert no further dependencies.
Now we also have to assume that *buf* can magically handle those repos.
Without the sources we've been fetching the already built protobuf files which have a very streamlined format since they're built for consumption by *buf*.
Now we might be building with different build systems, at which point this becomes rather convoluted and complex, but potentially possible.

Now this section alone has significant assumptions and required effort so it's unlikely we'll find maintainers willing to build and maintain that, as we'd basically vendor protobuf outside the source repo.

skipping the build
------------------

zitadel on buf.build
^^^^^^^^^^^^^^^^^^^^

There's another option, technically.
We could fetch the entire zitadel protobuf build from *buf.build*; it's on there.
If we somehow managed to fetch the entirety of it including the dependencies, or maybe even go all-in and download the code-gen'd bindings from there (which seems to be a thing?) we'd only have to fetch that and FOD it.
I don't particularly like the idea, but if it could be as simple as fetching a tar and extracting it over the source repo in preBuild then I guess it works.
With the *BSR commit* being immutable and pinned this should work fine, so we'd just have to update that with respects to the corresponding zitadel version, which may or may not cause headaches.
Since the output should be tied to the commit we should also be able to fetch that using *buf* if need be, and not worry about version changes.
However I have not looked into that.… basically at all.

Context
=======

BSR commit
----------

A repository on a *BSR* has a "commit" structure for the artifacts like git has for repository contents.
Commits can be pinned in a *buf.lock* file.
They look like your usual sha256 and are a secure hash over the entire commit contents, so they are verifiable.
Since we're talking about the hash of the output, this has no 1:1 relation with the source code repository; source changes which do not touch the proto files or do not cause a semantic change do not generate a new commit.

buf.build
---------

*buf.build* is the flagship instance of a *BSR*.

buf.yaml
--------

The configuration file for a *buf* build.
Notably there are two versions, v1 and v2, with a different structure and slightly different feature set.
The v2 is also much closer to the buf workspace configuration for v1, but differences exist.

buf.lock
--------

Similar to Cargo.lock or whatever else system you know, *buf* allows pinning a dependency to a specific *BSR commit*, thereby allowing you to reproduce a build (if you have connectivity of course).

buf
---

*buf* is a CLI tool for building protobuf specs and using plugins to generate bindings.

BSR
---

A Buf Schema Registry or *BSR* is sort of a combined CI service which gets protobuf input using *buf*, and builds it, offers artifacts, documentation, and some extra features.
This is how *buf* builds plugins since plugins are basically containers and [buf does not want to depend on a container runtime](https://redirect.github.com/bufbuild/buf/issues/2543#issuecomment-1841804678).

It also offers a *BSR API*.

The *BSR API* is a gRPC and protobuf based API offered by *BSR* instances for querying information.
As far as I can tell there is no REST API available?

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/zi/zitadel/console.nix |   3 +-
 pkgs/by-name/zi/zitadel/package.nix |  62 +++++++--
 pkgs/by-name/zi/zitadel/source.json |  29 ++++
 pkgs/by-name/zi/zitadel/update.py   | 205 ++++++++++++++++++++++++++++
 4 files changed, 287 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/zi/zitadel/source.json
 create mode 100755 pkgs/by-name/zi/zitadel/update.py

diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 46b62a41c40e..6dcd2beb1c31 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -28,7 +28,6 @@ let
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-UzmwUUYg0my3noAQNtlUEBQ+K6GVnBSkWj4CzoaoLKw=";
   };
 in
 stdenv.mkDerivation {
@@ -41,7 +40,7 @@ stdenv.mkDerivation {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${zitadelRepo}/console/yarn.lock";
-    hash = "sha256-ekgLd5DTOBZWuT63QnTjx40ZYvLKZh+FXCn+h5vj9qQ=";
+    hash = (builtins.fromJSON (builtins.readFile ./source.json)).yarnHash;
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 78e2fa9c2274..cd19132fd3b0 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -13,17 +13,19 @@
   protoc-gen-validate,
   sass,
   statik,
+  yq-go,
+  emptyDirectory,
 }:
 
 let
-  version = "2.71.7";
+  generatedSrc = builtins.fromJSON (builtins.readFile ./source.json);
+  inherit (generatedSrc) version goModulesHash;
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
     rev = "v${version}";
-    hash = "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=";
+    hash = generatedSrc.repoHash;
   };
-  goModulesHash = "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=";
 
   buildZitadelProtocGen =
     name:
@@ -48,6 +50,34 @@ let
   protoc-gen-authoption = buildZitadelProtocGen "authoption";
   protoc-gen-zitadel = buildZitadelProtocGen "zitadel";
 
+  fetchProtobufDep =
+    {
+      remote,
+      owner,
+      repository,
+      commit,
+      hash,
+    }:
+    stdenv.mkDerivation {
+      pname = "${repository}-buf-dep";
+      version = commit;
+
+      src = emptyDirectory;
+
+      nativeBuildInputs = [
+        buf
+        cacert
+      ];
+
+      buildPhase = ''
+        env HOME=$TMPDIR buf export --output=$out ${lib.escapeShellArg "${remote}/${owner}/${repository}:${commit}"}
+      '';
+
+      outputHashMode = "recursive";
+      outputHashAlgo = "sha256";
+      outputHash = hash;
+    };
+
   # Buf downloads dependencies from an external repo - there doesn't seem to
   # really be any good way around it. We'll use a fixed-output derivation so it
   # can download what it needs, and output the relevant generated code for use
@@ -60,7 +90,6 @@ let
       bufArgs ? "",
       workDir ? ".",
       outputPath,
-      hash,
     }:
     stdenv.mkDerivation {
       pname = "${pname}-buf-generated";
@@ -72,20 +101,32 @@ let
       nativeBuildInputs = nativeBuildInputs ++ [
         buf
         cacert
+        yq-go
       ];
 
+      protobufReplacements = builtins.toJSON (builtins.attrNames generatedSrc.protobufDeps);
+      passAsFile = [ "protobufReplacements" ];
+
       buildPhase = ''
+        runHook preBuild
+
+        yq --inplace '.deps = []' proto/buf.yaml
+        yq --inplace '.deps = []' proto/buf.lock
+        yq eval-all --inplace '[ select(fileIndex == 0),select(fileIndex == 1) ] | .[0].directories += .[1] | .[0]' buf.work.yaml $protobufReplacementsPath
+        ${lib.concatLines (
+          lib.flip lib.mapAttrsToList generatedSrc.protobufDeps (
+            name: dep: "ln -s ${fetchProtobufDep dep} ${name}"
+          )
+        )}
         cd ${workDir}
-        HOME=$TMPDIR buf generate ${bufArgs}
+        env HOME=$TMPDIR buf generate --debug ${bufArgs}
+
+        runHook postBuild
       '';
 
       installPhase = ''
         cp -r ${outputPath} $out
       '';
-
-      outputHashMode = "recursive";
-      outputHashAlgo = "sha256";
-      outputHash = hash;
     };
 
   protobufGenerated = generateProtobufCode {
@@ -100,7 +141,6 @@ let
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-rc5A2bQ2iWkybprQ7IWsQ/LLAQxPqhlxzVvPn8Ec56E=";
   };
 in
 buildGoModule rec {
@@ -145,9 +185,11 @@ buildGoModule rec {
   '';
 
   passthru = {
+    inherit fetchProtobufDep;
     console = callPackage (import ./console.nix {
       inherit generateProtobufCode version zitadelRepo;
     }) { };
+    updateScript = ./update.py;
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/zi/zitadel/source.json b/pkgs/by-name/zi/zitadel/source.json
new file mode 100644
index 000000000000..b872faedbe31
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel/source.json
@@ -0,0 +1,29 @@
+{
+  "version": "2.71.7",
+  "repoHash": "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=",
+  "yarnHash": "sha256-ekgLd5DTOBZWuT63QnTjx40ZYvLKZh+FXCn+h5vj9qQ=",
+  "goModulesHash": "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=",
+  "protobufDeps": {
+    "protoc-gen-validate": {
+      "hash": "sha256-xil1euaa8TI7rlCdb5tnFVfKgorRMbtmvJSsE2hsmAs=",
+      "remote": "buf.build",
+      "owner": "envoyproxy",
+      "repository": "protoc-gen-validate",
+      "commit": "6607b10f00ed4a3d98f906807131c44a"
+    },
+    "googleapis": {
+      "hash": "sha256-Kb5BLmfInJe1Q5rollD0B8gPOVkeFtIeDhQ/WGpIKmY=",
+      "remote": "buf.build",
+      "owner": "googleapis",
+      "repository": "googleapis",
+      "commit": "75b4300737fb4efca0831636be94e517"
+    },
+    "grpc-gateway": {
+      "hash": "sha256-Kpu8XdLTU5Z6omb58Ogik/RjDHLH8e6SqPuwiRYY9nE=",
+      "remote": "buf.build",
+      "owner": "grpc-ecosystem",
+      "repository": "grpc-gateway",
+      "commit": "a1ecdc58eccd49aa8bea2a7a9022dc27"
+    }
+  }
+}
diff --git a/pkgs/by-name/zi/zitadel/update.py b/pkgs/by-name/zi/zitadel/update.py
new file mode 100755
index 000000000000..ebe6eb13db3b
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel/update.py
@@ -0,0 +1,205 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 python3.pkgs.semver python3.pkgs.pyyaml buf prefetch-yarn-deps
+from urllib.request import Request, urlopen
+import dataclasses
+import subprocess
+import os.path
+import semver
+from typing import (
+    Optional,
+    Dict,
+    List,
+)
+import json
+import yaml
+import os
+import tempfile
+
+
+SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
+NIXPKGS = os.path.abspath(os.path.join(SCRIPT_DIR, "../../../../"))
+
+
+OWNER = "zitadel"
+REPO = "zitadel"
+
+FAKEHASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+
+@dataclasses.dataclass
+class Pin:
+    version: str
+    repoHash: str = FAKEHASH
+    yarnHash: str = FAKEHASH
+    goModulesHash: str = FAKEHASH
+    protobufDeps: List[Dict] = dataclasses.field(default_factory=list)
+
+    filename: Optional[str] = None
+
+    def write(self) -> None:
+        if not self.filename:
+            raise ValueError("No filename set")
+
+        with open(self.filename, "w") as fd:
+            pin = dataclasses.asdict(self)
+            del pin["filename"]
+            json.dump(pin, fd, indent=2)
+            fd.write("\n")
+
+
+def github_get(path: str) -> Dict:
+    """Send a GET request to GitHub, optionally adding GITHUB_TOKEN auth header"""
+    url = f"https://api.github.com/{path.lstrip('/')}"
+    print(f"Retrieving {url}")
+
+    req = Request(url)
+
+    if "GITHUB_TOKEN" in os.environ:
+        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
+
+    with urlopen(req) as resp:
+        return json.loads(resp.read())
+
+
+def get_release(owner: str, repo: str, tag: str) -> str:
+    return github_get(f"/repos/{owner}/{repo}/releases/tags/{tag}")
+
+
+def run_cmd(cmd: List[str]) -> str:
+    """Run a command."""
+
+    proc = subprocess.run(
+        cmd,
+        check=True,
+        stdout=subprocess.PIPE,
+    )
+
+    return proc.stdout
+
+def nix_prefetch(url: str, unpack: bool = True):
+    """Prefetch a URL."""
+    print(f"Prefetching {url}")
+
+    cmd = [ "nix-prefetch-url", "--print-path" ]
+    if unpack:
+        cmd.append("--unpack")
+    cmd.append(url)
+
+    out = run_cmd(cmd)
+    out = out.decode().split("\n")
+    return { "hash": out[0], "path": out[1], }
+
+
+def get_latest_tag(owner: str, repo: str, prerelease: bool = False) -> str:
+    """Get the latest tag from a GitHub Repo"""
+    tags: List[str] = []
+
+    # We hope that the newest release is in the first page of results.
+    # This should be the case unless there was a significant amount of prereleases.
+    # Collect all of them and sort so we can figure out the latest one.
+    for i in range(1,2):  # change the upper bound if the first page is ever *not* enough
+        resp = github_get(f"/repos/{owner}/{repo}/releases?page={i}")
+        if not resp:
+            break
+
+        # Filter out unparseable tags
+        for tag in resp:
+            try:
+                parsed = semver.Version.parse(tag["name"].lstrip("v"))
+                if (
+                    tag["draft"]
+                    or (not prerelease and (parsed.prerelease or tag["prerelease"]))
+                ):  # Filter out release candidates
+                    continue
+            except ValueError:
+                continue
+            else:
+                tags.append(tag)
+
+    # Sort and return latest
+    return sorted(tags, key=lambda tag: semver.Version.parse(tag["name"].lstrip("v")))[-1]
+
+
+def get_fod_hash(attr: str) -> str:
+    """
+    Get fixed output hash for attribute.
+    This depends on a fixed output derivation with the fake hash (lib.fakeHash).
+    """
+
+    print(f"Getting fixed output hash for {attr}")
+
+    proc = subprocess.run(["nix-build", NIXPKGS, "-A", attr], stderr=subprocess.PIPE)
+    if proc.returncode != 1:
+        raise ValueError("Expected nix-build to fail")
+
+    correctHash = FAKEHASH
+
+    # iterate over the stderr lines in reverse
+    for line in proc.stderr.decode().split("\n")[::-1]:
+        cols = line.split()
+        # find the correct hash
+        if cols and cols[0] == "got:":
+            correctHash = cols[1]
+        # but only return it after ensuring it's the missing one
+        if cols and cols[0] == "specified:" and cols[1] == FAKEHASH:
+            return correctHash
+
+    raise ValueError("No fixed output hash found")
+
+def prefetch_protobuf_dep(remote: str, owner: str, repository: str, commit: str) -> Dict:
+    """Prefetch protobuf dependencies."""
+
+    print(f"Prefetching protobuf dependency {repository}")
+
+    with tempfile.TemporaryDirectory() as tmp:
+        cache_dir = os.path.join(tmp, ".cache")
+        repo_dir = os.path.join(tmp, repository)
+        run_cmd([ "env", f"BUF_CACHE_DIR={cache_dir}", "buf", "export", "-o", repo_dir, f"{remote}/{owner}/{repository}:{commit}", ])
+        dir_hash = run_cmd([ "nix-hash", "--type", "sha256", repo_dir, ])
+        dir_hash = run_cmd([ "nix-hash", "--to-sri", "--type", "sha256", dir_hash.strip(), ])
+
+    return {
+        "hash": dir_hash.strip().decode(),
+        "remote": remote,
+        "owner": owner,
+        "repository": repository,
+        "commit": commit,
+    }
+
+
+def prefetch_yarn_deps(yarn_lock: str) -> str:
+    """Prefetch yarn dependencies from lock file."""
+
+    print(f"Prefetching yarn dependencies for '{yarn_lock}'")
+
+    sha = run_cmd([ "prefetch-yarn-deps", yarn_lock, ]).strip()
+    sri = run_cmd([ "nix-hash", "--to-sri", "--base64", "--type", "sha256", sha, ]).strip()
+    return f"sha256-{sri.decode()}"
+
+if __name__ == "__main__":
+    hash_file = os.path.join(SCRIPT_DIR, "source.json")
+    # Get server version
+    tag = get_latest_tag(OWNER, REPO)
+    version = tag["name"].lstrip("v")
+
+    # short circuit for the update script infra
+    # otherwise they'd fetch a bunch of stuff on every run even if there's no new version
+    if version == os.getenv("UPDATE_NIX_OLD_VERSION"):
+        print("No updates available, exitting...")
+        exit(0)
+
+    print(f"Updating to {version}")
+    repo = nix_prefetch(tag['tarball_url'])
+    repoHash = run_cmd([ "nix-hash", "--to-sri", "--type", "sha256", repo["hash"], ]).strip().decode()
+    repoPath = os.path.abspath(repo['path'])
+
+    with open(os.path.join(repoPath, "proto", "buf.lock"), "r") as f:
+        protobufDeps = yaml.load(f, yaml.loader.SafeLoader)["deps"]
+
+    protobufDeps = {dep["repository"]: prefetch_protobuf_dep(**dep) for dep in protobufDeps}
+    yarnHash = prefetch_yarn_deps(os.path.join(repoPath, "console", "yarn.lock"))
+
+    pin = Pin(version, repoHash, yarnHash, protobufDeps=protobufDeps, filename=hash_file)
+    pin.write()
+    pin.goModulesHash = get_fod_hash(REPO)
+    pin.write()
+
