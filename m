From: "TessyJames28" <tessyjames28@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arandr: patch to set mtime=0
Date: Tue, 01 Apr 2025 16:11:31 +0000
Message-ID: <395218.patch.1b5975ac2584@nixpkgs.nixlore.dev>
In-Reply-To: <395218@nixpkgs.nixlore.dev>
References: <395218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395218/commits/1b5975ac2584a96047947967d22ec223157d9d89
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index 9c8f86e2c9b3..1e34130070d1 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  fetchFromGitLab,
   python3Packages,
   gobject-introspection,
   gsettings-desktop-schemas,
@@ -16,11 +17,21 @@ buildPythonApplication rec {
   pname = "arandr";
   version = "0.1.11";
 
-  src = fetchurl {
-    url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
-    hash = "sha256-5Mu+Npi7gSs5V3CHAXS+AJS7rrOREFqBH5X0LrGCrgI=";
+  #src = fetchurl {
+    #url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
+    #hash = "sha256-5Mu+Npi7gSs5V3CHAXS+AJS7rrOREFqBH5X0LrGCrgI=";
+  #};
+
+  src = fetchFromGitLab {
+    owner = "arandr";
+    repo = "arandr";
+    rev = version;
+    hash = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
   };
 
+  patches = [ ./gzip-timestamp-fix.patch ]; # patch that set mtime=0 in setup.py
+  patchFlags = [ "-p0" ];
+
   preBuild = ''
     rm -rf data/po/*
   '';
