From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] theforceengine: 1.15.000 -> 1.22.200
Date: Mon, 24 Mar 2025 01:19:47 +0000
Message-ID: <392571.patch.7745700a00df@nixpkgs.nixlore.dev>
In-Reply-To: <392571@nixpkgs.nixlore.dev>
References: <392571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392571/commits/7745700a00dff4cd481810e312afeb1bce0cb034
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theforceengine/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
index 5135dda20a5e..6ba0bf344b68 100644
--- a/pkgs/by-name/th/theforceengine/package.nix
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   SDL2,
   SDL2_image,
   rtaudio,
@@ -22,23 +21,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "theforceengine";
-  version = "1.15.000";
+  version = "1.22.200";
 
   src = fetchFromGitHub {
     owner = "luciusDXL";
     repo = "TheForceEngine";
     rev = "v${version}";
-    hash = "sha256-pcPR2KCGbyL1JABF30yJrlcLPGU2h0//Ghf7e7zYO0s=";
+    hash = "sha256-Mvp9VrPk36wNTUwNQT83JPOEO72Xhqmhkn3/KfZhQX4=";
   };
 
-  patches = [
-    # https://github.com/luciusDXL/TheForceEngine/pull/493 -- fixes finding data files outside program directory
-    (fetchpatch {
-      url = "https://github.com/luciusDXL/TheForceEngine/commit/476a5277666bfdffb33ed10bdd1177bfe8ec3a70.diff";
-      hash = "sha256-ZcfKIXQMcWMmnM4xfQRd/Ozl09vkQr3jUxZ5e4Mw5CU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -58,7 +49,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_EDITOR" true)
-    (lib.cmakeBool "ENABLE_FORCE_SCRIPT" true)
   ];
 
   prePatch = ''
