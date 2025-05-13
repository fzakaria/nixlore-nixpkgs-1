From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] added buildNpmPackage variant
Date: Tue, 13 May 2025 08:21:22 +0000
Message-ID: <406702.patch.361bd25ec56f@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/361bd25ec56f7f265d99469dd09b2998bf2d8319
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/vscode-js-debug/default.nix | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
index ab8dbbdc2f9e..82b3de0bdbe5 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
@@ -1,6 +1,7 @@
 {
   pkgs,
   nodejs_20,
+  buildNpmPackage,
   fetchFromGitHub,
   vimUtils,
   system
@@ -14,12 +15,16 @@ let
     rev = "v1.100.0";
     sha256 = "sha256-y3N54lOTI9IdRv2WgZd1e7ntUHh/qd9ybIi7Copd/wA=";
   };
-  srcDeps = fetchFromGitHub {
-    owner = "relief-melone";
-    repo = "vscode-js-debug-nixpkgs-dependencies";
-    rev = "v1.100.0";
-    sha256 = "sha256-gWS01tlFVyV7/VCsR1TJkaosdmcsFQI5tyUwheFnuVM=";
-  };
+
+  nodePackage = buildNpmPackage (finalAttrs: {
+    inherit src;
+
+    pname = "vscode-js-debug";
+    version = "v1.100.0";
+
+    npmPackFlags = [ "--ignore-scripts" ];
+    NODE_OPTIONS = "--openssl-legacy-provider";
+  });
 
   def = import ./dependencies/default.nix;
 
@@ -37,9 +42,9 @@ vimUtils.buildVimPlugin {
   nativeBuildInputs = [ nodejs ];
 
   buildPhase = ''
-    ln -s ${nodeDependencies}/lib/node_modules ./node_modules
+    ln -s ${nodePackage}/lib/node_modules ./node_modules
 
-    export PATH="${nodeDependencies}/bin:$PATH"
+    export PATH="${nodePackage}/bin:$PATH"
     export XDG_CACHE_HOME=$(pwd)/node-gyp-cache
 
     npx gulp dapDebugServer
