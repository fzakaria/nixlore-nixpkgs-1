From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] p11-kit: remove `--timeout-multiplier`
Date: Thu, 21 Nov 2024 03:11:38 +0000
Message-ID: <357752.patch.ee8234357300@nixpkgs.nixlore.dev>
In-Reply-To: <357752@nixpkgs.nixlore.dev>
References: <357752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357752/commits/ee823435730070492d0ae8c85b975e103e867aaa
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary as of 54522e10d558fa88e032d24b426ec788d34a70ec.
---
 pkgs/by-name/p1/p11-kit/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index 316265e07bef..b520c7087ba7 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -60,11 +60,6 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
-  ${if stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64 then "mesonCheckFlags" else null} = [
-    # Tests regularly exceed the default timeout on `x86_64-darwin`.
-    "--timeout-multiplier=0"
-  ];
-
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   postPatch = ''
