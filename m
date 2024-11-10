From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gss: use autoreconfHook
Date: Sun, 10 Nov 2024 03:24:49 +0000
Message-ID: <354903.patch.960e0254744b@nixpkgs.nixlore.dev>
In-Reply-To: <354903@nixpkgs.nixlore.dev>
References: <354903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354903/commits/960e0254744b5213bb422b9840945255bce6f90e
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the provided configure script will break the build by using invalid c
attributes on clang-19. using autoreconfHook fixes this.
---
 pkgs/development/libraries/gss/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gss/default.nix b/pkgs/development/libraries/gss/default.nix
index 1271c52a4a8c..18020cf425f9 100644
--- a/pkgs/development/libraries/gss/default.nix
+++ b/pkgs/development/libraries/gss/default.nix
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
