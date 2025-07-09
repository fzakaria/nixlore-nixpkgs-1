From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] fix: npm_config_nodedir
Date: Wed, 09 Jul 2025 06:42:55 +0000
Message-ID: <423710.patch.8091dcbc6c01@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/8091dcbc6c012e2e5537ece20524d33d634eb182
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 32 ++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 571676db549f..788b911a452b 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -1,9 +1,27 @@
 {
+  ## Helpers to Nix packaging
   lib,
-  buildNpmPackage
   fetchFromGitHub,
+
+  ## Nix packaging tooling
+  buildNpmPackage,
+
+  ## Needed for Executing package.json scripts
+  nodejs_22,
+  python3,
+  electron_36,
+
+  ## Needed for Compiling the native modules
+  pkg-config,
+  libsecret,
+  libX11,
+  libxkbfile,
 }:
 
+let
+  nodejs = nodejs_22;
+in
+
 buildNpmPackage rec {
   pname = "theia";
   version = "1.63.2";
@@ -15,6 +33,18 @@ buildNpmPackage rec {
     hash = "sha256-XMI+QsxXdrNSU+zJe+lOfYGkTimYiUJszYVE/sKfVHk=";
   };
 
+  npmDepsHash = "sha256-SOMlSKPSItkLkOZe7s5RwJdbLHoqTSZsEOUsjGqDmCg=";
+  makeCacheWritable = true;
+
+  env = {
+    DEBUG = "electron-rebuild";
+    # ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+    ## gyp FetchError: web request failed: getaddrinfo EAI_AGAIN
+    ## Fix: specify node headers for step `gyp verb get node dir`
+    npm_config_nodedir = "${nodejs}";
+  };
+
   # [Long] Description summarised manually from following 3 pages:
   # https://eclipsesource.com/blogs/2018/06/20/welcome-at-eclipse-theia/
   # https://eclipsesource.com/blogs/2024/07/12/vs-code-vs-theia-ide/
