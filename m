From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] redocly-cli: Fix cli naming, to redocly
Date: Fri, 28 Mar 2025 06:01:56 +0000
Message-ID: <393902.patch.6797b9fca338@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/6797b9fca33872619928f17bb905cea6c169575b
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index d4b98ff514d2..0b606c6ab5d2 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   buildNpmPackage,
   fetchFromGitHub,
   makeWrapper,
@@ -34,9 +35,18 @@ buildNpmPackage rec {
     cp -R packages/core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/openapi-core
     cp -R packages/respect-core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/respect-core
 
-    mkdir $out/bin
-    makeWrapper $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js \
-      $out/bin/redocly \
+    # Create a wrapper script to force the correct command name (Nodejs uses argv[1] for command name)
+    mkdir -p $out/bin
+    cat <<EOF > $out/bin/redocly
+    #!${lib.getBin pkgs.nodejs}/bin/node
+    // Override argv[1] to show "redocly" instead of "cli.js"
+    process.argv[1] = 'redocly';
+    require('$out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js');
+    EOF
+    chmod +x $out/bin/redocly
+
+    # Add telemetry and update notice flags
+    wrapProgram $out/bin/redocly \
       --set-default REDOCLY_TELEMETRY off \
       --set-default REDOCLY_SUPPRESS_UPDATE_NOTICE true
   '';
