From: "Justus Perlwitz" <hello@justus.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thc-hydra: add samba to enable smb2 support
Date: Tue, 20 Aug 2024 03:39:37 +0000
Message-ID: <335977.patch.314daa9fc997@nixpkgs.nixlore.dev>
In-Reply-To: <335977@nixpkgs.nixlore.dev>
References: <335977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335977/commits/314daa9fc997b51be1d02842b4faaffb2fa2c692
X-GitHub-Login: justuswilhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using hydra with smb2. For example, to list all available
smb2 module options in hydra, run:

hydra -U smb2
---
 pkgs/tools/security/thc-hydra/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
index 6d366fd3e80b..fc68205299fe 100644
--- a/pkgs/tools/security/thc-hydra/default.nix
+++ b/pkgs/tools/security/thc-hydra/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, zlib, openssl, ncurses, libidn, pcre, libssh, libmysqlclient, postgresql
+{ stdenv, lib, fetchFromGitHub, zlib, openssl, ncurses, libidn, pcre, libssh, libmysqlclient, postgresql, samba
 , withGUI ? false, makeWrapper, pkg-config, gtk2 }:
 
 stdenv.mkDerivation rec {
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     zlib openssl ncurses libidn pcre libssh libmysqlclient postgresql
+    samba
   ] ++ lib.optional withGUI gtk2;
 
   enableParallelBuilding = true;
