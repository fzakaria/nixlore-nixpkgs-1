From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] fix: Use hard coded npm_config_tarball
Date: Wed, 09 Jul 2025 06:43:00 +0000
Message-ID: <423710.patch.16c05c0506eb@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/16c05c0506ebe783775c9ecaf194b07f19b4cc0c
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index ee3ed1669381..fa3907100e56 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -2,6 +2,7 @@
   ## Helpers to Nix packaging
   lib,
   fetchFromGitHub,
+  fetchurl,
 
   ## Nix packaging tooling
   buildNpmPackage,
@@ -20,6 +21,14 @@
 
 let
   nodejs = nodejs_22;
+
+  nodeHeaders = fetchurl {
+    # url = "https://www.electronjs.org/headers/v30.1.2/node-v30.1.2-headers.tar.gz";
+    # hash = "sha256-YtDOBBC6rn60rWDRXKBFa1U+p5VUyeYZpijiPBACYdw=";
+    # TODO: Programatise the version used:  ~~~v          ~~~v
+    url = "https://nodejs.org/download/release/v22.16.0/node-v22.16.0-headers.tar.gz";
+    hash = "sha256-pg5aVD+rXlEFUllIxZbUl0xhfzlgbO9265TDvx35oGw=";
+  };
 in
 
 buildNpmPackage (finalAttrs: {
@@ -45,7 +54,8 @@ buildNpmPackage (finalAttrs: {
 
     ## gyp FetchError: web request failed: getaddrinfo EAI_AGAIN
     ## Fix: specify node headers for step `gyp verb get node dir`
-    npm_config_nodedir = "${nodejs}";
+    npm_config_tarball = "${nodeHeaders}";
+    # npm_config_nodedir = "${nodejs}";
   };
 
   npmBuildScript = "build:electron";
