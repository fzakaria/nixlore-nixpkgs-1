From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] substituteAllFiles: move to by-name
Date: Tue, 02 Apr 2024 17:18:21 +0000
Message-ID: <301002.patch.2977f11151c0@nixpkgs.nixlore.dev>
In-Reply-To: <301002@nixpkgs.nixlore.dev>
References: <301002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301002/commits/2977f11151c07c995fdb85b83143a46cf26b7f74
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../substitute-files/substitute-all-files.nix | 26 -------------------
 .../by-name/su/substituteAllFiles/package.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/build-support/substitute-files/substitute-all-files.nix
 create mode 100644 pkgs/by-name/su/substituteAllFiles/package.nix

diff --git a/pkgs/build-support/substitute-files/substitute-all-files.nix b/pkgs/build-support/substitute-files/substitute-all-files.nix
deleted file mode 100644
index 682e976dcfe5..000000000000
--- a/pkgs/build-support/substitute-files/substitute-all-files.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv }:
-
-args:
-
-stdenv.mkDerivation ({
-  name = if args ? name then args.name else baseNameOf (toString args.src);
-  builder = builtins.toFile "builder.sh" ''
-    source $stdenv/setup
-    set -o pipefail
-
-    eval "$preInstall"
-
-    args=
-
-    pushd "$src"
-    echo -ne "${lib.concatStringsSep "\\0" args.files}" | xargs -0 -n1 -I {} -- find {} -type f -print0 | while read -d "" line; do
-      mkdir -p "$out/$(dirname "$line")"
-      substituteAll "$line" "$out/$line"
-    done
-    popd
-
-    eval "$postInstall"
-  '';
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-} // args)
diff --git a/pkgs/by-name/su/substituteAllFiles/package.nix b/pkgs/by-name/su/substituteAllFiles/package.nix
new file mode 100644
index 000000000000..682e976dcfe5
--- /dev/null
+++ b/pkgs/by-name/su/substituteAllFiles/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv }:
+
+args:
+
+stdenv.mkDerivation ({
+  name = if args ? name then args.name else baseNameOf (toString args.src);
+  builder = builtins.toFile "builder.sh" ''
+    source $stdenv/setup
+    set -o pipefail
+
+    eval "$preInstall"
+
+    args=
+
+    pushd "$src"
+    echo -ne "${lib.concatStringsSep "\\0" args.files}" | xargs -0 -n1 -I {} -- find {} -type f -print0 | while read -d "" line; do
+      mkdir -p "$out/$(dirname "$line")"
+      substituteAll "$line" "$out/$line"
+    done
+    popd
+
+    eval "$postInstall"
+  '';
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+} // args)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2576a229bbfa..74f90658e79c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1373,8 +1373,6 @@ with pkgs;
 
   subnetcalc = callPackage ../tools/networking/subnetcalc { };
 
-  substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
-
   replaceDependency = callPackage ../build-support/replace-dependency.nix { };
 
   nukeReferences = callPackage ../build-support/nuke-references {
