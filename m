From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorrent: fix cross-compilation
Date: Sat, 16 Nov 2024 18:43:32 +0000
Message-ID: <356537.patch.3fa636bc15eb@nixpkgs.nixlore.dev>
In-Reply-To: <356537@nixpkgs.nixlore.dev>
References: <356537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356537/commits/3fa636bc15ebdb84ac2a0c479ea412ae90cce860
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script for libtorrent will attempt to compile and run a
small program during the build, which won't work when we are building
with a compiler that produces a program that won't run natively on the
build platform.
---
 pkgs/by-name/li/libtorrent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
index 97affd79850c..14198f003bbd 100644
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ b/pkgs/by-name/li/libtorrent/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  configureFlags = [ "--enable-aligned=yes" ];
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   enableParallelBuilding = true;
