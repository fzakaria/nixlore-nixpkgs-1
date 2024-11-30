From: "Graham Leggett" <minfrin@sharp.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Upgrade redwax-tool to v0.9.7.
Date: Sat, 30 Nov 2024 08:41:31 +0000
Message-ID: <360341.patch.32f1efc20c7a@nixpkgs.nixlore.dev>
In-Reply-To: <360341@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341/commits/32f1efc20c7acdcd5d5c0adf36b1b149dc154a17
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redwax-tool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index 50a2d36699e7..713e90a99098 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -1,19 +1,19 @@
 { lib, stdenv, fetchsvn
 , autoreconfHook, pkg-config, txt2man, which
-, openssl, apr, aprutil
+, openssl, nss, p11-kit, libical, ldns, libunbound, apr, aprutil
 }:
 
 stdenv.mkDerivation rec {
   pname = "redwax-tool";
-  version = "0.9.1";
+  version = "0.9.7";
 
   src = fetchsvn {
     url = "https://source.redwax.eu/svn/redwax/rt/redwax-tool/tags/redwax-tool-${version}/";
-    sha256 = "sha256-MWSB1AkkRS18UUHGq8EWv3OIXPSVHpmrdD5Eq1VdbkA=";
+    sha256 = "sha256-fill-me-in";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config txt2man which ];
-  buildInputs = [ openssl apr aprutil ];
+  buildInputs = [ openssl nss p11-kit libical ldns libunbound apr aprutil ];
 
   meta = with lib; {
     homepage = "https://redwax.eu/rt/";
