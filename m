From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.basswood-av: use cython_3_1
Date: Mon, 30 Jun 2025 09:31:29 +0000
Message-ID: <421197.patch.56b9f694dd41@nixpkgs.nixlore.dev>
In-Reply-To: <421197@nixpkgs.nixlore.dev>
References: <421197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421197/commits/56b9f694dd4162fdd557125f87b1af3730bbabac
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/basswood-av/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/basswood-av/default.nix b/pkgs/development/python-modules/basswood-av/default.nix
index 2216ffce3500..38b9997efb63 100644
--- a/pkgs/development/python-modules/basswood-av/default.nix
+++ b/pkgs/development/python-modules/basswood-av/default.nix
@@ -4,19 +4,10 @@
   fetchFromGitHub,
   setuptools,
   pkg-config,
-  cython,
+  cython_3_1,
   ffmpeg,
 }:
 
-let
-  cython' = cython.overrideAttrs (oldAttrs: rec {
-    version = "3.1.0";
-    src = oldAttrs.src.override {
-      tag = version;
-      hash = "sha256-3/C0+ygGgNvw75ZN02Q70TLFa1U4jVgWQDG5FGWErTg=";
-    };
-  });
-in
 buildPythonPackage rec {
   pname = "basswood-av";
   version = "15.2.1";
@@ -31,7 +22,7 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    cython'
+    cython_3_1
   ];
 
   nativeBuildInputs = [ pkg-config ];
