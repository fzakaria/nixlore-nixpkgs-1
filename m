From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-bidi: add missing dependency libiconv to fix darwin build
Date: Sun, 15 Sep 2024 21:32:20 +0000
Message-ID: <342149.patch.678de7fd6a35@nixpkgs.nixlore.dev>
In-Reply-To: <342149@nixpkgs.nixlore.dev>
References: <342149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342149/commits/678de7fd6a35904429ee8c511a2f7f2b218d0add
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-bidi/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-bidi/default.nix b/pkgs/development/python-modules/python-bidi/default.nix
index 0c35e6579696..f2b52b1cbc70 100644
--- a/pkgs/development/python-modules/python-bidi/default.nix
+++ b/pkgs/development/python-modules/python-bidi/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
+  libiconv,
   pytestCheckHook,
 }:
 
@@ -24,6 +25,8 @@ buildPythonPackage rec {
     hash = "sha256-34R8T8cXiX1iRx/Zb51Eb/nf0wLpN38hz0VnsmzPzws=";
   };
 
+  buildInputs = [ libiconv ];
+
   build-system = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
@@ -35,11 +38,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/MeirKriheli/python-bidi";
     description = "Pure python implementation of the BiDi layout algorithm";
     mainProgram = "pybidi";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ freezeboy ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ freezeboy ];
   };
 }
