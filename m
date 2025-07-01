From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bitwuzla: provide optional dep aiger
Date: Tue, 01 Jul 2025 13:41:41 +0000
Message-ID: <421506.patch.6eb203573f65@nixpkgs.nixlore.dev>
In-Reply-To: <421506@nixpkgs.nixlore.dev>
References: <421506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421506/commits/6eb203573f65b46e7d8424ca5e9c4ce93b0b47a2
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index f139e14a61ca..41af36b28ab6 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -17,6 +17,7 @@
   zlib,
   pkg-config,
   cmake,
+  aiger,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     zlib
     kissat
+    aiger
   ];
 
   mesonFlags = [
@@ -77,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddefault_library=shared"
     "-Dcryptominisat=true"
     "-Dkissat=true"
+    "-Daiger=true"
 
     (lib.strings.mesonEnable "testing" finalAttrs.finalPackage.doCheck)
   ];
