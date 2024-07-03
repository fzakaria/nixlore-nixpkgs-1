From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spades: mark broken for darwin
Date: Wed, 03 Jul 2024 22:25:55 +0000
Message-ID: <324428.patch.8573cefc90b2@nixpkgs.nixlore.dev>
In-Reply-To: <324428@nixpkgs.nixlore.dev>
References: <324428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324428/commits/8573cefc90b29c5338607a63db2d53c1d4b51718
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/264908242/nixlog/1
---
 pkgs/by-name/sp/spades/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
index 74b23059cf7b..8ec4b71400d5 100644
--- a/pkgs/by-name/sp/spades/package.nix
+++ b/pkgs/by-name/sp/spades/package.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-darwin"
     ];
     maintainers = with lib.maintainers; [ bzizou ];
-    broken = stdenv.hostPlatform.isMusl;
+    broken = stdenv.hostPlatform.isMusl && stdenv.isDarwin;
   };
 })
