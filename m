From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] pkgsStatic.libargon2: fix broken symlinks
Date: Wed, 22 Jan 2025 21:29:03 +0000
Message-ID: <375938.patch.08dd8483525b@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/08dd8483525b5e98d418c333ed4ef69afaaa1388
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this variable has its default value, the build system will try to
create symlinks to its shared libraries, which don't exist in a static
build.
---
 pkgs/by-name/li/libargon2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libargon2/package.nix b/pkgs/by-name/li/libargon2/package.nix
index ca9049503dc7..0dbedc23577c 100644
--- a/pkgs/by-name/li/libargon2/package.nix
+++ b/pkgs/by-name/li/libargon2/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isStatic [
       "LIBRARIES=$(LIB_ST)"
+      "LINKED_LIB_EXT="
     ];
 
   meta = with lib; {
