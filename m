From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] openvscode-server: explain a few env vars
Date: Thu, 20 Feb 2025 13:08:50 +0000
Message-ID: <383648.patch.65747ff62a5a@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/65747ff62a5a31574ab2168e709b59f39a7a1543
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index f2ee8dc889ed..cd5b77d07206 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -77,14 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
         done
       '';
 
-  npm_config_nodedir = nodejs;
-  npm_config_node_gyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
-
   NODE_OPTIONS = "--openssl-legacy-provider";
   NODE_ENV = "production";
+
+  # skip unnecessary binary downloads
   PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  # ensure the correct node-gyp (from nixpkgs) is used
   NIX_NODEJS_BUILDNPMPACKAGE = "1";
+  npm_config_nodedir = nodejs;
+  npm_config_node_gyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
 
   nativeBuildInputs = [
     nodejs
