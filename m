From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "buildNodePackage: enable strictDeps"
Date: Wed, 21 May 2025 03:03:17 +0000
Message-ID: <409271.patch.0bc2923ef75d@nixpkgs.nixlore.dev>
In-Reply-To: <409271@nixpkgs.nixlore.dev>
References: <409271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409271/commits/0bc2923ef75d233ac70c4ee68a7ff8e302faeeb0
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e0705250d2b9b192aa0ee430d61e4039c91d1f55, which
broke patching `#!/usr/bin/env node` shebangs.

It also modified a generated file, which would get reverted the next
time node-env.nix is regenerated.

If we want to enable strictDeps for node packages we should update
node2nix instead.
---
 pkgs/development/node-packages/node-env.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index f5a9db742566..4154ce72634c 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -540,17 +540,16 @@ let
     in
     stdenv.mkDerivation (
       {
-        name = name + lib.optionalString (version != null) "-${version}";
-        strictDeps = true;
+        name = "${name}${if version == null then "" else "-${version}"}";
         buildInputs =
-          [ tarWrapper ]
+          [
+            tarWrapper
+            python
+            nodejs
+          ]
           ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
           ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
           ++ buildInputs;
-        propagatedNativeBuildInputs = [
-          nodejs
-          python
-        ];
 
         inherit nodejs;
 
