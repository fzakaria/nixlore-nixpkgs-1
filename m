From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swaytools: cleanup
Date: Sat, 19 Apr 2025 03:05:47 +0000
Message-ID: <399933.patch.90cee57c0ca8@nixpkgs.nixlore.dev>
In-Reply-To: <399933@nixpkgs.nixlore.dev>
References: <399933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399933/commits/90cee57c0ca8e0d4c257234a8de5c722a62ef4ca
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swaytools/default.nix | 20 ++++++++++----------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
index 3f994ef03eb2..45884093a7a2 100644
--- a/pkgs/tools/wayland/swaytools/default.nix
+++ b/pkgs/tools/wayland/swaytools/default.nix
@@ -1,15 +1,13 @@
 {
   lib,
-  setuptools,
-  buildPythonApplication,
+  python3Packages,
   fetchFromGitHub,
   slurp,
+  nix-update-script,
 }:
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "swaytools";
   version = "0.1.2";
-
   format = "pyproject";
 
   src = fetchFromGitHub {
@@ -19,15 +17,17 @@ buildPythonApplication rec {
     sha256 = "sha256-UoWK53B1DNmKwNLFwJW1ZEm9dwMOvQeO03+RoMl6M0Q=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = with python3Packages; [ setuptools ];
 
   propagatedBuildInputs = [ slurp ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://github.com/tmccombs/swaytools";
     description = "Collection of simple tools for sway (and i3)";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ atila ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ atila ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e02b83ccb7c4..07347ec2de57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2266,7 +2266,7 @@ with pkgs;
     wlroots = wlroots_0_18;
   };
 
-  swaytools = python3Packages.callPackage ../tools/wayland/swaytools { };
+  swaytools = callPackage ../tools/wayland/swaytools { };
 
   cambrinary = python3Packages.callPackage ../applications/misc/cambrinary { };
 
