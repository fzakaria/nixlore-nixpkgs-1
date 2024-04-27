From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] colorstorm: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:01 +0000
Message-ID: <307268.patch.30f8acbf7259@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/30f8acbf7259f1b1910f9830dc4c25e31a157382
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/colorstorm/default.nix | 30 -------------------
 pkgs/by-name/co/colorstorm/package.nix        | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/misc/colorstorm/default.nix
 create mode 100644 pkgs/by-name/co/colorstorm/package.nix

diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
deleted file mode 100644
index d3892204afcd..000000000000
--- a/pkgs/applications/misc/colorstorm/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "colorstorm";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "benbusby";
-    repo = "colorstorm";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-6+P+QQpP1jxsydqhVrZkjl1gaqNcx4kS2994hOBhtu8=";
-  };
-
-  nativeBuildInputs = [
-    zig.hook
-  ];
-
-  meta = {
-    description = "A color theme generator for editors and terminal emulators";
-    homepage = "https://github.com/benbusby/colorstorm";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    inherit (zig.meta) platforms;
-    mainProgram = "colorstorm";
-  };
-})
diff --git a/pkgs/by-name/co/colorstorm/package.nix b/pkgs/by-name/co/colorstorm/package.nix
new file mode 100644
index 000000000000..d3892204afcd
--- /dev/null
+++ b/pkgs/by-name/co/colorstorm/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "colorstorm";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "benbusby";
+    repo = "colorstorm";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6+P+QQpP1jxsydqhVrZkjl1gaqNcx4kS2994hOBhtu8=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  meta = {
+    description = "A color theme generator for editors and terminal emulators";
+    homepage = "https://github.com/benbusby/colorstorm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    inherit (zig.meta) platforms;
+    mainProgram = "colorstorm";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e9a3c9aa670..4ed0f9661778 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -520,7 +520,7 @@ with pkgs;
 
   colorpicker = callPackage ../tools/misc/colorpicker { };
 
-  colorstorm = callPackage ../applications/misc/colorstorm {
+  colorstorm = callPackage ../by-name/co/colorstorm/package.nix {
     zig = zig_0_9;
   };
 
