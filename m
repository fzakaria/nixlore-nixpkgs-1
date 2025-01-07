From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldns: run autoreconfHook
Date: Tue, 07 Jan 2025 08:19:30 +0000
Message-ID: <371722.patch.e2d137d8539b@nixpkgs.nixlore.dev>
In-Reply-To: <371722@nixpkgs.nixlore.dev>
References: <371722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371722/commits/e2d137d8539b0eb500eb650b12ccdbad40660488
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pregenerated configure script does not generate dynamic libraries
on OpenBSD. Run autoreconfHook to generate a working one
---
 pkgs/by-name/ld/ldns/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ldns/package.nix b/pkgs/by-name/ld/ldns/package.nix
index ed0a570a7503..42caae4fed34 100644
--- a/pkgs/by-name/ld/ldns/package.nix
+++ b/pkgs/by-name/ld/ldns/package.nix
@@ -6,6 +6,7 @@
   perl,
   which,
   dns-root-data,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +29,11 @@ stdenv.mkDerivation rec {
     "examples"
   ];
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    perl
+    autoreconfHook
+  ];
+
   buildInputs = [ openssl ];
 
   configureFlags =
