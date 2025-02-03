From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amule: fix build
Date: Mon, 03 Feb 2025 13:34:39 +0000
Message-ID: <379098.patch.ee9fcdbd2f7a@nixpkgs.nixlore.dev>
In-Reply-To: <379098@nixpkgs.nixlore.dev>
References: <379098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379098/commits/ee9fcdbd2f7a9ad420da733810fc88e08cb345c5
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix to boost186
---
 pkgs/by-name/am/amule/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index 74098896d0c7..73e1ad752ec5 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -13,7 +13,7 @@
   perl,
   cryptopp,
   libupnp,
-  boost, # Not using boost leads to crashes with gtk3
+  boost186, # Not using boost leads to crashes with gtk3
   gettext,
   libpng,
   pkg-config,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
       perl
       cryptopp.dev
       libupnp
-      boost
+      boost186
     ]
     ++ lib.optional httpServer libpng
     ++ lib.optional client libX11;
