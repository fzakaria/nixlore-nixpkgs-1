From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] redocly: Move env variables to wrapper script
Date: Fri, 28 Mar 2025 06:01:57 +0000
Message-ID: <393902.patch.048624b8c9e4@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/048624b8c9e45b7c90767f6a43526fb3f6c97e49
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 0b606c6ab5d2..263caa672c1e 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -1,9 +1,8 @@
 {
   lib,
-  pkgs,
+  nodejs,
   buildNpmPackage,
   fetchFromGitHub,
-  makeWrapper,
   redocly,
   testers,
 }:
@@ -23,7 +22,7 @@ buildNpmPackage rec {
 
   npmBuildScript = "prepare";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [];
 
   postBuild = ''
     npm --prefix packages/cli run copy-assets
@@ -38,17 +37,17 @@ buildNpmPackage rec {
     # Create a wrapper script to force the correct command name (Nodejs uses argv[1] for command name)
     mkdir -p $out/bin
     cat <<EOF > $out/bin/redocly
-    #!${lib.getBin pkgs.nodejs}/bin/node
+    #!${lib.getBin nodejs}/bin/node
     // Override argv[1] to show "redocly" instead of "cli.js"
     process.argv[1] = 'redocly';
+
+    // Set environment variables directly
+    process.env.REDOCLY_TELEMETRY = "off";
+    process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = "true"
+
     require('$out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js');
     EOF
     chmod +x $out/bin/redocly
-
-    # Add telemetry and update notice flags
-    wrapProgram $out/bin/redocly \
-      --set-default REDOCLY_TELEMETRY off \
-      --set-default REDOCLY_SUPPRESS_UPDATE_NOTICE true
   '';
 
   passthru = {
