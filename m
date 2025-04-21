From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosdepth: remove unused pcre dependency
Date: Mon, 21 Apr 2025 06:24:16 +0000
Message-ID: <400471.patch.a99cff8d2323@nixpkgs.nixlore.dev>
In-Reply-To: <400471@nixpkgs.nixlore.dev>
References: <400471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400471/commits/a99cff8d232399c1d78fdd5ed2b3125ea153c5c1
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 0.2.5 mosdepth no longer uses pcre as a dependency
---
 pkgs/by-name/mo/mosdepth/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mo/mosdepth/package.nix b/pkgs/by-name/mo/mosdepth/package.nix
index befa0db0636f..cd110fdec8cd 100644
--- a/pkgs/by-name/mo/mosdepth/package.nix
+++ b/pkgs/by-name/mo/mosdepth/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNimPackage,
   fetchFromGitHub,
-  pcre,
   versionCheckHook,
 }:
 
@@ -21,7 +20,6 @@ buildNimPackage (finalAttrs: {
 
   lockFile = ./lock.json;
 
-  buildInputs = [ pcre ];
   nativeBuildInputs = [ versionCheckHook ];
 
   nimFlags = [ ''--passC:"-Wno-incompatible-pointer-types"'' ];
