From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dstask: 0.26 -> 0.27
Date: Sat, 08 Mar 2025 21:15:10 +0000
Message-ID: <388299.patch.df3a56c39b3f@nixpkgs.nixlore.dev>
In-Reply-To: <388299@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299/commits/df3a56c39b3f31a2963dfad96ff4d75367e552c5
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This latest version was released in december 2024
---
 pkgs/by-name/ds/dstask/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index fbe139309760..6f384c67a07f 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule rec {
   pname = "dstask";
-  version = "0.26";
+  version = "0.27";
 
   nativeBuildInputs = [
     installShellFiles
@@ -22,17 +22,11 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "naggie";
     repo = pname;
-    tag = version;
-    hash = "sha256-bepG8QuOJnV2j1AWNSmfExx+Kpg0TIIhhuS54kftbQc=";
+    rev = version;
+    sha256 = "sha256-bepG8QuOJnV2j1AWNSmfExx+Kpg0TIIhhuS54kftbQc=";
   };
 
-  # Set vendorHash to null because dstask vendors its dependencies (meaning
-  # that third party dependencies are stored in the repository).
-  #
-  # Ref <https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633204382>
-  # and <https://github.com/NixOS/nixpkgs/blob/d4226e3a4b5fcf988027147164e86665d382bbfa/pkgs/development/go-modules/generic/default.nix#L18>
-  vendorHash = null;
-
+  vendorHash = "sha256-/0ZCqL2dXgeeYlcBmkIOGcB+XJ0J2mSV5xOQJT3Dy9k=";
   doCheck = false;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
