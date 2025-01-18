From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_u2f: 1.3.1 -> 1.3.2
Date: Sat, 18 Jan 2025 11:05:33 +0000
Message-ID: <374776.patch.aff75d6ae09c@nixpkgs.nixlore.dev>
In-Reply-To: <374776@nixpkgs.nixlore.dev>
References: <374776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374776/commits/aff75d6ae09c95b5e3f3e15b484e61ebdb1626f1
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Yubico/pam-u2f/blob/pam_u2f-1.3.2/NEWS
---
 pkgs/by-name/pa/pam_u2f/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pam_u2f/package.nix b/pkgs/by-name/pa/pam_u2f/package.nix
index a3606d871278..f3cf5168e67a 100644
--- a/pkgs/by-name/pa/pam_u2f/package.nix
+++ b/pkgs/by-name/pa/pam_u2f/package.nix
@@ -6,15 +6,16 @@
   libfido2,
   pam,
   openssl,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pam_u2f";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchurl {
     url = "https://developers.yubico.com/pam-u2f/Releases/${pname}-${version}.tar.gz";
-    hash = "sha256-mhNUmUf4RPazq2kdca+09vAKRdFl/tJ7AcZsB3UKk4c=";
+    hash = "sha256-OL59GJcnHLP+45HSODs1r8EmrUMakanebpkQjBLMlJA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -36,6 +37,10 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
+  passthru.tests = {
+    pam_u2f = nixosTests.pam-u2f;
+  };
+
   meta = with lib; {
     homepage = "https://developers.yubico.com/pam-u2f/";
     description = "PAM module for allowing authentication with a U2F device";
