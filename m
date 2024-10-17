From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tellico: use stdenv.mkDerivation
Date: Thu, 17 Oct 2024 06:05:59 +0000
Message-ID: <349210.patch.9db2b2e4411a@nixpkgs.nixlore.dev>
In-Reply-To: <349210@nixpkgs.nixlore.dev>
References: <349210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349210/commits/9db2b2e4411aaac25c210cfca005943706d81e54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 pkgs/applications/misc/tellico/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
index 29affc68586c..4fd35bee7e93 100644
--- a/pkgs/applications/misc/tellico/default.nix
+++ b/pkgs/applications/misc/tellico/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchFromGitLab
 , mkDerivation
 , cmake
@@ -20,9 +21,10 @@
 , qtwebengine
 , solid
 , taglib
+, wrapQtAppsHook
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "tellico";
   version = "4.0.1";
 
@@ -39,6 +41,7 @@ mkDerivation rec {
     extra-cmake-modules
     kdoctools
     makeWrapper
+    wrapQtAppsHook
   ];
 
   buildInputs = [
