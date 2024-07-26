From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep.libobjc2: 2.1 -> 2.2.1
Date: Fri, 26 Jul 2024 12:22:15 +0000
Message-ID: <330159.patch.5eb1cba085cd@nixpkgs.nixlore.dev>
In-Reply-To: <330159@nixpkgs.nixlore.dev>
References: <330159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330159/commits/5eb1cba085cdeee0fae171956f60887ae5bcb878
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gnustep/libobjc2/releases/tag/v2.2
https://github.com/gnustep/libobjc2/releases/tag/v2.2.1
---
 pkgs/desktops/gnustep/libobjc2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnustep/libobjc2/default.nix b/pkgs/desktops/gnustep/libobjc2/default.nix
index 2e487fddf431..ce83250fe678 100644
--- a/pkgs/desktops/gnustep/libobjc2/default.nix
+++ b/pkgs/desktops/gnustep/libobjc2/default.nix
@@ -2,21 +2,23 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, robin-map
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libobjc2";
-  version = "2.1";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "gnustep";
     repo = "libobjc2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iDOVEDnTAfg9r3/kdHp7hzX2oIjO1ovaqgrlIV7V68M=";
+    hash = "sha256-+NP214bbisk7dCFAHaxnhNOfC/0bZLp8Dd2A9F2vK+s=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake ];
+  buildInputs = [ robin-map ];
 
   cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
 
