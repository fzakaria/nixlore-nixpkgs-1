From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] openldap: use systemdLibs instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:26 +0000
Message-ID: <264163.patch.99a1dd96b160@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/99a1dd96b16036dd3d65f1980f71761bc09d5570
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 277d3008bf2a..2a088d773513 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -8,7 +8,7 @@
 , libsodium
 , libtool
 , openssl
-, systemdMinimal
+, systemdLibs
 , libxcrypt
 
 # passthru
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     openssl
   ] ++ lib.optionals (stdenv.isLinux) [
     libxcrypt # causes linking issues on *-darwin
-    systemdMinimal
+    systemdLibs
   ];
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
