From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mihomo-party: 1.4.8 -> 1.5.1
Date: Sat, 12 Oct 2024 16:16:56 +0000
Message-ID: <348111.patch.5854669061fd@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/5854669061fd44b68622b374d3210eb8b3a89c42
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 11 +++++++----
 pkgs/by-name/mi/mihomo-party/update.sh   |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index b4781cee7582..87cba7d8f2c3 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.4.8";
+  version = "1.5.1";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-nPnPvF3rCJWk2gI4gy2pZfWI+QrwaE55HKpvOhV/5T0=";
-        aarch64-linux = "sha256-zaUtbJ+uc+xNCb2pxxkg2kLQctTvXSAYRyTKAJ9+a5s=";
+        x86_64-linux = "sha256-NY6mpzKUxRlm28lmkR7VCau0jqnRIem2XCqIM8Kxjzc=";
+        aarch64-linux = "sha256-plZEy3cMqrv9GdLnNTj8kIPka8IiMfc+jL0zTsvePeQ=";
       };
     in
     fetchurl {
@@ -86,7 +86,10 @@ stdenv.mkDerivation {
     description = "Another Mihomo GUI";
     homepage = "https://github.com/mihomo-party-org/mihomo-party";
     mainProgram = "mihomo-party";
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = lib.platforms.darwin ++ [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     broken = stdenv.hostPlatform.isDarwin;
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
index 6dacde73c500..165d86a0100a 100755
--- a/pkgs/by-name/mi/mihomo-party/update.sh
+++ b/pkgs/by-name/mi/mihomo-party/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash curl coreutils jq common-updater-scripts
+#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
 
 latestTag=$(curl https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
