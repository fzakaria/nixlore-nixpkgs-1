From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bviplus: fix build with gcc14
Date: Sun, 09 Mar 2025 18:05:33 +0000
Message-ID: <388491.patch.4e63062e76a9@nixpkgs.nixlore.dev>
In-Reply-To: <388491@nixpkgs.nixlore.dev>
References: <388491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388491/commits/4e63062e76a9be5c73cff8cf144ace24fa01eace
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bv/bviplus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bv/bviplus/package.nix b/pkgs/by-name/bv/bviplus/package.nix
index d322b27c7598..e6c299d3846b 100644
--- a/pkgs/by-name/bv/bviplus/package.nix
+++ b/pkgs/by-name/bv/bviplus/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "CFLAGS=-fgnu89-inline" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-int";
+
   meta = with lib; {
     description = "Ncurses based hex editor with a vim-like interface";
     homepage = "https://bviplus.sourceforge.net";
