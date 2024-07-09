From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libgssglue: use krb5 lib output
Date: Tue, 09 Jul 2024 19:49:34 +0000
Message-ID: <325926.patch.5f5c2e1f038f@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926/commits/5f5c2e1f038f795accf9e712951f3ef1169712c2
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgssglue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
index ef9b3d282156..b11c9e3600a5 100644
--- a/pkgs/development/libraries/libgssglue/default.nix
+++ b/pkgs/development/libraries/libgssglue/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   autoreconfHook,
-  libkrb5,
+  krb5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p $out/etc
     cat <<EOF > $out/etc/gssapi_mech.conf
-    ${libkrb5}/lib/libgssapi_krb5.so mechglue_internal_krb5_init
+    ${lib.getLib krb5}/lib/libgssapi_krb5.so mechglue_internal_krb5_init
     EOF
   '';
 
