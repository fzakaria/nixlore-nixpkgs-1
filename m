From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhugetblfs: unmark as broken on aarch64
Date: Mon, 30 Oct 2023 20:37:45 +0000
Message-ID: <264439.patch.8fae7d958bac@nixpkgs.nixlore.dev>
In-Reply-To: <264439@nixpkgs.nixlore.dev>
References: <264439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264439/commits/8fae7d958bac88865b9c4ce25831b2c2308c5829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see in the NEWS file it's supported: https://github.com/libhugetlbfs/libhugetlbfs/blob/master/NEWS
And it builds just fine
---
 pkgs/development/libraries/libhugetlbfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
index 8e036cc663cd..ff83b1835b50 100644
--- a/pkgs/development/libraries/libhugetlbfs/default.nix
+++ b/pkgs/development/libraries/libhugetlbfs/default.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
     badPlatforms = flatten [
       systems.inspect.platformPatterns.isStatic
       systems.inspect.patterns.isMusl
-      systems.inspect.patterns.isAarch64
     ];
   };
 }
