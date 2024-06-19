From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: add updateScript
Date: Wed, 19 Jun 2024 19:42:51 +0000
Message-ID: <321100.patch.2a501003c7cc@nixpkgs.nixlore.dev>
In-Reply-To: <321100@nixpkgs.nixlore.dev>
References: <321100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321100/commits/2a501003c7cc333ce302e4100f6f1559ca9f7695
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 6d94cf3ad4eb..20cd4742a49b 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -3,6 +3,9 @@
 , buildNpmPackage
 , php83
 , nixosTests
+, writeScript
+, prefetch-npm-deps
+, nix-update
 , dataDir ? "/var/lib/firefly-iii"
 }:
 
@@ -39,8 +42,18 @@ phpPackage.buildComposerProject (finalAttrs: {
   vendorHash = "sha256-mDVmZUCER1eaTXhh8VIbGbPkkpOeE6fTBhq8UnTlWPc=";
 
   passthru = {
-    inherit phpPackage;
+    inherit phpPackage assets;
     tests = nixosTests.firefly-iii;
+    updateScript = writeScript "update-firefly" ''
+        NEW_VERSION=$(curl --silent https://api.github.com/repos/firefly-iii/firefly-iii/releases/latest | jq -r '.tag_name')
+        OLD_HASH="$(nix --extra-experimental-features nix-command eval -f default.nix --raw firefly-iii.assets.npmDepsHash)"
+        FILE="$(mktemp)"
+        curl --silent https://raw.githubusercontent.com/firefly-iii/firefly-iii/$NEW_VERSION/package-lock.json > "$FILE"
+        NEW_HASH=$(${lib.getExe prefetch-npm-deps} "$FILE")
+        rm "$FILE"
+        sed -e "s#$OLD_HASH#$NEW_HASH#" -i pkgs/by-name/fi/firefly-iii/package.nix
+        ${lib.getExe nix-update} firefly-iii --version "$NEW_VERSION"
+      '';
   };
 
   postInstall = ''
@@ -56,6 +69,6 @@ phpPackage.buildComposerProject (finalAttrs: {
     description = "Firefly III: a personal finances manager";
     homepage = "https://github.com/firefly-iii/firefly-iii";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.savyajha ];
+    maintainers = [ lib.maintainers.savyajha lib.maintainers.patrickdag ];
   };
 })
