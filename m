From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmpd: Fix GCC 14 build
Date: Mon, 23 Dec 2024 16:50:12 +0000
Message-ID: <367692.patch.2181bfd0a3c8@nixpkgs.nixlore.dev>
In-Reply-To: <367692@nixpkgs.nixlore.dev>
References: <367692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367692/commits/2181bfd0a3c8512fe50a29e1063e5e12bf2669b4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/281958201/nixlog/3

Note that this is also needed by latest clang.
---
 pkgs/by-name/li/libmpd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libmpd/package.nix b/pkgs/by-name/li/libmpd/package.nix
index a509134318d4..c186379cde4e 100644
--- a/pkgs/by-name/li/libmpd/package.nix
+++ b/pkgs/by-name/li/libmpd/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r doc/html $devdoc/share/devhelp/libmpd/doxygen
   '';
 
+  # Fix GCC 14 build
+  # https://hydra.nixos.org/build/281958201/nixlog/3
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
   meta = with lib; {
     description = "Higher level access to MPD functions";
     homepage = "https://www.musicpd.org/download/libmpd/";
