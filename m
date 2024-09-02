From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlg: fix build
Date: Mon, 02 Sep 2024 11:33:01 +0000
Message-ID: <338987.patch.6c7f4e924ee8@nixpkgs.nixlore.dev>
In-Reply-To: <338987@nixpkgs.nixlore.dev>
References: <338987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338987/commits/6c7f4e924ee8c12f1a5b6f51fa456292d36262e6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlg/package.nix | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlg/package.nix b/pkgs/by-name/yt/yt-dlg/package.nix
index ee5f288b5ab1..c40befc28d8e 100644
--- a/pkgs/by-name/yt/yt-dlg/package.nix
+++ b/pkgs/by-name/yt/yt-dlg/package.nix
@@ -1,27 +1,9 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
-  fetchPypi
+  fetchPypi,
 }:
-let
-  python3' =
-    (python3.override {
-      packageOverrides = final: prev: {
-        wxpython = prev.wxpython.overrideAttrs rec {
-          version = "4.2.0";
-          src = fetchPypi {
-            pname = "wxPython";
-            inherit version;
-            hash = "sha256-ZjzrxFCdfl0RNRiGX+J093+VQ0xdV7w4btWNZc7thsc=";
-          };
-        };
-      };
-    });
-
-  python3Packages = python3'.pkgs;
-
-in
 python3Packages.buildPythonApplication rec {
   pname = "yt-dlg";
   version = "1.8.5";
@@ -34,6 +16,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   pyproject = true;
+  pythonRelaxDeps = [ "wxpython" ];
   build-system = with python3Packages; [
     setuptools
     wheel
