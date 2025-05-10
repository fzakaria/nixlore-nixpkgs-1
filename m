From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchMazetteDeps: init
Date: Sat, 10 May 2025 15:30:48 +0000
Message-ID: <405920.patch.e7aa9836d28f@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920/commits/e7aa9836d28f7e8d5eee8870a8947777e4193a3e
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchMazetteDeps/default.nix              | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/build-support/fetchMazetteDeps/default.nix

diff --git a/pkgs/build-support/fetchMazetteDeps/default.nix b/pkgs/build-support/fetchMazetteDeps/default.nix
new file mode 100644
index 000000000000..58c35a6d5888
--- /dev/null
+++ b/pkgs/build-support/fetchMazetteDeps/default.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  mazette,
+}:
+
+{
+  mazettefile,
+  lockfile,
+  hash,
+}:
+
+let
+  hash_ =
+    if hash != "" then
+      {
+        outputHashAlgo = null;
+        outputHash = hash;
+      }
+    else
+      {
+        outputHashAlgo = "sha256";
+        outputHash = lib.fakeSha256;
+      };
+in
+stdenv.mkDerivation (
+  {
+    name = "mazette-cache";
+    outputHashMode = "recursive";
+
+    dontUnpack = true;
+    dontInstall = true;
+    dontFixup = true;
+
+    nativeBuildInputs = [ mazette ];
+
+    inherit mazettefile lockfile;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export XDG_CACHE_HOME=$NIX_BUILD_TOP/.cache
+      mkdir -p $XDG_CACHE_HOME
+      cp $mazettefile $lockfile .
+      mazette install
+      mv $XDG_CACHE_HOME $out
+
+      runHook postBuild
+    '';
+  }
+  // hash_
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66ee99867806..c5d4adfd0199 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -516,6 +516,8 @@ with pkgs;
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  fetchMazetteDeps = callPackage ../build-support/fetchMazetteDeps { };
+
   fetchpijul = callPackage ../build-support/fetchpijul { };
 
   inherit (callPackages ../build-support/node/fetch-yarn-deps { })
