From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: write updater script
Date: Fri, 04 Jul 2025 20:03:57 +0000
Message-ID: <422506.patch.86a014551a3b@nixpkgs.nixlore.dev>
In-Reply-To: <422506@nixpkgs.nixlore.dev>
References: <422506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422506/commits/86a014551a3b644ec5c1c39f557d6c1e5cec917e
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 5ee358e3148e..03e532bcd82c 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   php,
   nixosTests,
+  writeScript,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
@@ -24,6 +25,13 @@ php.buildComposerProject2 (finalAttrs: {
     tests = {
       inherit (nixosTests) drupal;
     };
+    updateScript = writeScript "update.sh" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p common-updater-scripts xmlstarlet
+      set -eu -o pipefail
+      version=$(curl -k --silent --globoff "https://updates.drupal.org/release-history/drupal/current" | xmlstarlet sel -t -v "project/releases/release[1]/tag")
+      update-source-version drupal $version --file=./pkgs/by-name/dr/drupal/package.nix
+    '';
   };
 
   meta = {
