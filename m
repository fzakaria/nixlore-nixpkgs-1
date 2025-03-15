From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundler: fix update
Date: Sat, 15 Mar 2025 16:18:51 +0000
Message-ID: <390174.patch.45a4603ea179@nixpkgs.nixlore.dev>
In-Reply-To: <390174@nixpkgs.nixlore.dev>
References: <390174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390174/commits/45a4603ea179493929985d15923f6efdeb37c34e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index b916a85837a4..f9345f777e3a 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -6,6 +6,7 @@
   testers,
   bundler,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildRubyGem rec {
@@ -28,20 +29,7 @@ buildRubyGem rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = writeScript "gem-update-script" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl common-updater-scripts jq
-
-      set -eu -o pipefail
-
-      latest_version=$(curl -s https://rubygems.org/api/v1/gems/${gemName}.json | jq --raw-output .version)
-      update-source-version ${gemName} "$latest_version"
-    '';
-    tests.version = testers.testVersion {
-      package = bundler;
-      command = "bundler -v";
-      version = version;
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
