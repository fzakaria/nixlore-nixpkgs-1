From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wakapi: add nixosTest to passthru
Date: Thu, 20 Mar 2025 10:14:37 +0000
Message-ID: <391530.patch.c2caea090996@nixpkgs.nixlore.dev>
In-Reply-To: <391530@nixpkgs.nixlore.dev>
References: <391530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391530/commits/c2caea090996365aa53dc2820e79485362be9c1a
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakapi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index e6d9ac1b50f2..af0f7680fe4d 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
   nix-update-script,
 }:
 let
@@ -32,6 +33,7 @@ buildGoModule {
   ];
 
   passthru = {
+    nixos = nixosTests.wakapi;
     updateScript = nix-update-script { };
   };
 
