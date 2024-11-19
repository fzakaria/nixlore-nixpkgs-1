From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylua: 0.20.0 -> 2.0.1
Date: Tue, 19 Nov 2024 01:04:41 +0000
Message-ID: <357129.patch.b2151a4837a3@nixpkgs.nixlore.dev>
In-Reply-To: <357129@nixpkgs.nixlore.dev>
References: <357129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357129/commits/b2151a4837a3179f7c6fcd79a1ac962f09d3f45a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JohnnyMorganz/StyLua/compare/v0.20.0...v2.0.1

https://github.com/johnnymorganz/stylua/blob/v2.0.0/CHANGELOG.md
https://github.com/johnnymorganz/stylua/blob/v2.0.1/CHANGELOG.md
---
 pkgs/by-name/st/stylua/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stylua/package.nix b/pkgs/by-name/st/stylua/package.nix
index b81b1f281b65..bb7bd8e99a7f 100644
--- a/pkgs/by-name/st/stylua/package.nix
+++ b/pkgs/by-name/st/stylua/package.nix
@@ -2,21 +2,21 @@
 , rustPlatform
 , fetchFromGitHub
   # lua54 implies lua52/lua53
-, features ? [ "lua54" "luau" ]
+, features ? [ "lua54" "luajit" "luau" ]
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "stylua";
-  version = "0.20.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "johnnymorganz";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-bqUmLtJLjImWqe06CeIWIU4FP+/Vxszp2yKMosVeyZM=";
+    sha256 = "sha256-/gCg1mJ4BDmgZ+jdWvns9CkhymWP3jdTqS7Z4n4zsO8=";
   };
 
-  cargoHash = "sha256-EMHt9oskPJCeAu/5VG6PaMt/4NTmNOaFTM5TMOy0BV8=";
+  cargoHash = "sha256-A1J1n/KsnZyB9pZFGcMojNU9FFGxk8p6TxlRNW6EwCs=";
 
   # remove cargo config so it can find the linker on aarch64-unknown-linux-gnu
   postPatch = ''
