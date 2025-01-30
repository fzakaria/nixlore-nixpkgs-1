From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.libargon2: fix broken symlinks
Date: Thu, 30 Jan 2025 15:39:53 +0000
Message-ID: <378025.patch.712dcd998c23@nixpkgs.nixlore.dev>
In-Reply-To: <378025@nixpkgs.nixlore.dev>
References: <378025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378025/commits/712dcd998c23814a175741e6dc02d6d77808d32b
X-GitHub-Login: alyssais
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
