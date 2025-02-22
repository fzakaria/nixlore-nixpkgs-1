From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains-toolbox: fix update script
Date: Sat, 22 Feb 2025 04:34:59 +0000
Message-ID: <384149.patch.00e06b641ac7@nixpkgs.nixlore.dev>
In-Reply-To: <384149@nixpkgs.nixlore.dev>
References: <384149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384149/commits/00e06b641ac7229f7d8cc5e95caba2d35a2d6631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
