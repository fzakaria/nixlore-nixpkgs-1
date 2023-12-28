From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importCargoLock: refactor
Date: Thu, 28 Dec 2023 11:50:19 +0000
Message-ID: <277315.patch.4c4288f938ec@nixpkgs.nixlore.dev>
In-Reply-To: <277315@nixpkgs.nixlore.dev>
References: <277315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277315/commits/4c4288f938ec43a4eb6c090f337e8173aafb2f01
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Inherits `builtins` & `lib` into scope
- Hoist static script derivation into higher scope
- Reduce some `let` scopes in `mkCrate`
---
 pkgs/build-support/rust/import-cargo-lock.nix | 69 ++++++++++---------
 1 file changed, 38 insertions(+), 31 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index e3fe57ef06da..dceee38e972b 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -1,5 +1,16 @@
 { fetchgit, fetchurl, lib, writers, python3Packages, runCommand, cargo, jq }:
 
+let
+  inherit (builtins) match elemAt readFile filter fromTOML deepSeq hasAttr listToAttrs attrNames;
+  inherit (lib) optionalAttrs mapAttrs' removePrefix hasPrefix optionalString assertMsg;
+
+  # Replaces values inherited by workspace members.
+  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values"
+    { libraries = with python3Packages; [ tomli tomli-w ]; flakeIgnore = [ "E501" "W503" ]; }
+    (readFile ./replace-workspace-values.py);
+
+in
+
 {
   # Cargo lock file
   lockFile ? null
@@ -29,46 +40,46 @@ let
   # Parse a git source into different components.
   parseGit = src:
     let
-      parts = builtins.match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
-      type = builtins.elemAt parts 2; # rev, tag or branch
-      value = builtins.elemAt parts 3;
+      parts = match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
+      type = elemAt parts 2; # rev, tag or branch
+      value = elemAt parts 3;
     in
       if parts == null then null
       else {
-        url = builtins.elemAt parts 0;
-        sha = builtins.elemAt parts 4;
-      } // lib.optionalAttrs (type != null) { inherit type value; };
+        url = elemAt parts 0;
+        sha = elemAt parts 4;
+      } // optionalAttrs (type != null) { inherit type value; };
 
   # shadows args.lockFileContents
   lockFileContents =
     if lockFile != null
-    then builtins.readFile lockFile
+    then readFile lockFile
     else args.lockFileContents;
 
-  parsedLockFile = builtins.fromTOML lockFileContents;
+  parsedLockFile = fromTOML lockFileContents;
 
   packages = parsedLockFile.package;
 
   # There is no source attribute for the source package itself. But
   # since we do not want to vendor the source package anyway, we can
   # safely skip it.
-  depPackages = builtins.filter (p: p ? "source") packages;
+  depPackages = filter (p: p ? "source") packages;
 
   # Create dependent crates from packages.
   #
   # Force evaluation of the git SHA -> hash mapping, so that an error is
   # thrown if there are stale hashes. We cannot rely on gitShaOutputHash
   # being evaluated otherwise, since there could be no git dependencies.
-  depCrates = builtins.deepSeq gitShaOutputHash (builtins.map mkCrate depPackages);
+  depCrates = deepSeq gitShaOutputHash (builtins.map mkCrate depPackages);
 
   # Map package name + version to git commit SHA for packages with a git source.
-  namesGitShas = builtins.listToAttrs (
-    builtins.map nameGitSha (builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages)
+  namesGitShas = listToAttrs (
+    map nameGitSha (filter (pkg: hasPrefix "git+" pkg.source) depPackages)
   );
 
-  nameGitSha = pkg: let gitParts = parseGit pkg.source; in {
+  nameGitSha = pkg: {
     name = "${pkg.name}-${pkg.version}";
-    value = gitParts.sha;
+    value = (parseGit pkg.source).sha;
   };
 
   # Convert the attrset provided through the `outputHashes` argument to a
@@ -79,7 +90,7 @@ let
   # workspace). By using the git commit SHA as a universal identifier,
   # the user does not have to specify the output hash for every package
   # individually.
-  gitShaOutputHash = lib.mapAttrs' (nameVer: hash:
+  gitShaOutputHash = mapAttrs' (nameVer: hash:
     let
       unusedHash = throw "A hash was specified for ${nameVer}, but there is no corresponding git dependency.";
       rev = namesGitShas.${nameVer} or unusedHash; in {
@@ -93,7 +104,7 @@ let
     let
       checksum = pkg.checksum or parsedLockFile.metadata."checksum ${pkg.name} ${pkg.version} (${pkg.source})";
     in
-    assert lib.assertMsg (checksum != null) ''
+    assert assertMsg (checksum != null) ''
       Package ${pkg.name} does not have a checksum.
     '';
     fetchurl {
@@ -106,29 +117,25 @@ let
     "https://github.com/rust-lang/crates.io-index" = "https://crates.io/api/v1/crates";
   } // extraRegistries;
 
-  # Replaces values inherited by workspace members.
-  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values"
-    { libraries = with python3Packages; [ tomli tomli-w ]; flakeIgnore = [ "E501" "W503" ]; }
-    (builtins.readFile ./replace-workspace-values.py);
-
   # Fetch and unpack a crate.
   mkCrate = pkg:
     let
-      gitParts = parseGit pkg.source;
-      registryIndexUrl = lib.removePrefix "registry+" pkg.source;
+      inherit (pkg) source;
+      registryIndexUrl = removePrefix "registry+" source;
+      crateTarball = fetchCrate pkg registries.${registryIndexUrl};
     in
-      if lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries then
-      let
-        crateTarball = fetchCrate pkg registries.${registryIndexUrl};
-      in runCommand "${pkg.name}-${pkg.version}" {} ''
+      if hasPrefix "registry+" source && hasAttr registryIndexUrl registries then
+      runCommand "${pkg.name}-${pkg.version}" {} ''
         mkdir $out
         tar xf "${crateTarball}" -C $out --strip-components=1
 
         # Cargo is happy with largely empty metadata.
         printf '{"files":{},"package":"${crateTarball.outputHash}"}' > "$out/.cargo-checksum.json"
       ''
-      else if gitParts != null then
+      else if hasPrefix "git+" source then
       let
+        gitParts = parseGit source;
+
         missingHash = throw ''
           No hash was found while vendoring the git dependency ${pkg.name}-${pkg.version}. You can add
           a hash through the `outputHashes` argument of `importCargoLock`:
@@ -201,9 +208,9 @@ let
 
         # Set up configuration for the vendor directory.
         cat > $out/.cargo-config <<EOF
-        [source."${gitParts.url}${lib.optionalString (gitParts ? type) "?${gitParts.type}=${gitParts.value}"}"]
+        [source."${gitParts.url}${optionalString (gitParts ? type) "?${gitParts.type}=${gitParts.value}"}"]
         git = "${gitParts.url}"
-        ${lib.optionalString (gitParts ? type) "${gitParts.type} = \"${gitParts.value}\""}
+        ${optionalString (gitParts ? type) "${gitParts.type} = \"${gitParts.value}\""}
         replace-with = "vendored-sources"
         EOF
       ''
@@ -236,7 +243,7 @@ EOF
 
     declare -A keysSeen
 
-    for registry in ${toString (builtins.attrNames extraRegistries)}; do
+    for registry in ${toString (attrNames extraRegistries)}; do
       cat >> $out/.cargo/config <<EOF
 
 [source."$registry"]
