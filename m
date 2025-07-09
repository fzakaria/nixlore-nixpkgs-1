From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] feat: Set npm log level
Date: Wed, 09 Jul 2025 06:42:57 +0000
Message-ID: <423710.patch.0b4d461056d5@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/0b4d461056d59da9412353eb015d2998f22a962e
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index a6df210fc667..a479df222c3e 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -37,7 +37,10 @@ buildNpmPackage (finalAttrs: {
   makeCacheWritable = true;
 
   env = {
-    DEBUG = "electron-rebuild";
+    # https://docs.npmjs.com/cli/v9/using-npm/config#loglevel
+    npm_config_loglevel = "verbose";
+
+    # DEBUG = "electron-rebuild";
     # ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
     ## gyp FetchError: web request failed: getaddrinfo EAI_AGAIN
