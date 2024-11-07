From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/73] gss: use autoreconfHook
Date: Thu, 07 Nov 2024 00:02:09 +0000
Message-ID: <354107.patch.90805a436c47@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107/commits/90805a436c4766be35c1fcf38bdde6206643e3a1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the provided configure script will break the build by using invalid c
attributes on clang-19. using autoreconfHook fixes this.
---
 pkgs/by-name/gs/gss/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gs/gss/package.nix b/pkgs/by-name/gs/gss/package.nix
index 1271c52a4a8c..18020cf425f9 100644
--- a/pkgs/by-name/gs/gss/package.nix
+++ b/pkgs/by-name/gs/gss/package.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
 , fetchurl
+, autoreconfHook
+, gtk-doc
 , withShishi ? !stdenv.hostPlatform.isDarwin
 , shishi
 }:
@@ -20,6 +22,8 @@ stdenv.mkDerivation rec {
     rm tests/krb5context.c
   '';
 
+  nativeBuildInputs = [ autoreconfHook gtk-doc ];
+
   buildInputs = lib.optional withShishi shishi;
 
   # ./stdint.h:89:5: error: expected value in expression
