From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Re-add test-pkgs to excluded-attrnames-at-any-depth
Date: Wed, 06 Nov 2024 12:38:00 +0000
Message-ID: <354004.patch.3e78bb1b324d@nixpkgs.nixlore.dev>
In-Reply-To: <354004@nixpkgs.nixlore.dev>
References: <354004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354004/commits/3e78bb1b324d357eda840dab85de065829152ce0
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test-pkgs was removed in
https://github.com/NixOS/nixpkgs/commit/ae5377916f14c48e82c76b04674253a1074c8ee5
add it back fix
```
nix-instantiate  --eval --strict -E '(import ./pkgs/top-level/release-attrpaths-superset.nix { }).paths
```
so it doesn't get caught in a cycle
---
 pkgs/top-level/release-attrpaths-superset.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 913cf0e6d7bf..293c856488a2 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -75,6 +75,7 @@ let
     newScope = true;
     scope = true;
     pkgs = true;
+    test-pkgs = true;
     callPackage = true;
     mkDerivation = true;
     overrideDerivation = true;
