From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jetbrains-toolbox: fix update script
Date: Fri, 25 Apr 2025 09:54:05 +0000
Message-ID: <401694.patch.04d5f166315e@nixpkgs.nixlore.dev>
In-Reply-To: <401694@nixpkgs.nixlore.dev>
References: <401694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401694/commits/04d5f166315ec4b7630137d7667d4543e62e09e1
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e833513a814ba4b5e4cfe21dd2334e3bc06ae2e)
---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e5d50b25d690..7610bffd00a3 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -9,6 +9,7 @@
   icu,
   genericUpdater,
   writeShellScript,
+  jq,
 }:
 let
   pname = "jetbrains-toolbox";
@@ -73,7 +74,7 @@ stdenv.mkDerivation {
   passthru.updateScript = genericUpdater {
     versionLister = writeShellScript "jetbrains-toolbox-versionLister" ''
       curl -Ls 'https://data.services.jetbrains.com/products?code=TBA&release.type=release' \
-        | jq -r '.[] | .releases | flatten[] | .build'
+        | ${lib.getExe jq} -r '.[] | .releases | flatten[] | .build'
     '';
   };
 
