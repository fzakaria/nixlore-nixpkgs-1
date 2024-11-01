From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] abduco: fix darwin build
Date: Fri, 01 Nov 2024 16:28:42 +0000
Message-ID: <352912.patch.0a3f21564fab@nixpkgs.nixlore.dev>
In-Reply-To: <352912@nixpkgs.nixlore.dev>
References: <352912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352912/commits/0a3f21564fabd3ecc88bf38bb863900c6d115fad
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/abduco/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
index eef5fe0df344..1f454d40bc85 100644
--- a/pkgs/tools/misc/abduco/default.nix
+++ b/pkgs/tools/misc/abduco/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchpatch, fetchzip, writeText, conf ? null }:
+{ lib, stdenv, fetchpatch, fetchzip, writeText, darwin, conf ? null }:
 
 let
   rev = "8c32909a159aaa9484c82b71f05b7a73321eb491";
@@ -21,6 +21,10 @@ stdenv.mkDerivation {
   installFlags = [ "install-completion" ];
   CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.libutil
+  ];
+
   patches = [
     # https://github.com/martanne/abduco/pull/22
     (fetchpatch {
