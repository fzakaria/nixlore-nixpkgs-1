From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] antora: move package into pkgs/by-name directory
Date: Sun, 04 Aug 2024 22:01:26 +0000
Message-ID: <332341.patch.3108e45ca898@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341/commits/3108e45ca898acec9e4e0b6b10e953b895631343
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the antora package from the deprecated location into the
pkgs/by-name directory to regroup future Antora packages.

Link: https://github.com/NixOS/nixpkgs/pull/332341
---
 pkgs/by-name/an/antora/package.nix            | 34 +++++++++++++++++++
 .../tools/documentation/antora/default.nix    | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/an/antora/package.nix
 delete mode 100644 pkgs/development/tools/documentation/antora/default.nix

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
new file mode 100644
index 000000000000..afd694d4d7de
--- /dev/null
+++ b/pkgs/by-name/an/antora/package.nix
@@ -0,0 +1,34 @@
+{ lib, buildNpmPackage, fetchFromGitLab }:
+
+buildNpmPackage rec {
+  pname = "antora";
+  version = "3.1.9";
+
+  src = fetchFromGitLab {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-hkavYC2LO8NRIRwHNWIJLRDkVnhAB4Di3IqL8uGt+U8=";
+  };
+
+  npmDepsHash = "sha256-ngreuitwUcIDVF6vW7fZA1OaVxr9fv7s0IjCErXlcxg=";
+
+  # This is to stop tests from being ran, as some of them fail due to trying to query remote repositories
+  postPatch = ''
+    substituteInPlace package.json --replace \
+      '"_mocha"' '""'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s $out/lib/node_modules/antora-build/packages/cli/bin/antora $out/bin/antora
+  '';
+
+  meta = with lib; {
+    description = "Modular documentation site generator. Designed for users of Asciidoctor";
+    mainProgram = "antora";
+    homepage = "https://antora.org";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.ehllie ];
+  };
+}
diff --git a/pkgs/development/tools/documentation/antora/default.nix b/pkgs/development/tools/documentation/antora/default.nix
deleted file mode 100644
index afd694d4d7de..000000000000
--- a/pkgs/development/tools/documentation/antora/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, buildNpmPackage, fetchFromGitLab }:
-
-buildNpmPackage rec {
-  pname = "antora";
-  version = "3.1.9";
-
-  src = fetchFromGitLab {
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-hkavYC2LO8NRIRwHNWIJLRDkVnhAB4Di3IqL8uGt+U8=";
-  };
-
-  npmDepsHash = "sha256-ngreuitwUcIDVF6vW7fZA1OaVxr9fv7s0IjCErXlcxg=";
-
-  # This is to stop tests from being ran, as some of them fail due to trying to query remote repositories
-  postPatch = ''
-    substituteInPlace package.json --replace \
-      '"_mocha"' '""'
-  '';
-
-  postInstall = ''
-    mkdir -p $out/bin
-    ln -s $out/lib/node_modules/antora-build/packages/cli/bin/antora $out/bin/antora
-  '';
-
-  meta = with lib; {
-    description = "Modular documentation site generator. Designed for users of Asciidoctor";
-    mainProgram = "antora";
-    homepage = "https://antora.org";
-    license = licenses.mpl20;
-    maintainers = [ maintainers.ehllie ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787f20384e3c..41885e71f464 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3006,8 +3006,6 @@ with pkgs;
 
   ansifilter = callPackage ../tools/text/ansifilter { };
 
-  antora = callPackage ../development/tools/documentation/antora { };
-
   apfs-fuse = callPackage ../tools/filesystems/apfs-fuse { };
 
   apk-tools = callPackage ../tools/package-management/apk-tools {
