From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] pkgs/top-level/release-outpaths-parallel.nix: cleanup
Date: Thu, 30 Nov 2023 04:14:04 +0000
Message-ID: <271101.patch.6827c2e7fc61@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/6827c2e7fc618e2771886ea559ee20fb44bc60ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths-parallel.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
index 8c624cb864b1..972dbf5f0496 100644
--- a/pkgs/top-level/release-outpaths-parallel.nix
+++ b/pkgs/top-level/release-outpaths-parallel.nix
@@ -37,17 +37,10 @@ let
     inherit checkMeta path includeBroken;
   };
 
-  filtered = lib.pipe myPaths [
+in
+  lib.pipe myPaths [
     (map (lib.splitString "."))
     (map (path: lib.setAttrByPath path (lib.attrByPath path null unfiltered)))
     (builtins.foldl' lib.recursiveUpdate {})
-  ];
-
-  recurseEverywhere = val:
-    if lib.isDerivation val || !(lib.isAttrs val)
-    then val
-    else (builtins.mapAttrs (_: v: recurseEverywhere v) val)
-         // { recurseForDerivations = true; };
+  ]
 
-in
-  recurseEverywhere filtered
