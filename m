From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] enh(nodeheaders): Set nodedir to nodejs
Date: Mon, 30 Jun 2025 15:14:29 +0000
Message-ID: <421273.patch.0a23588668dd@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/0a23588668dd4f1c837ee08ec99f54fa1f963f41
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 5ee9a6e9831a..2b9e58b3b2f2 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -2,7 +2,6 @@
   ## Helpers to Nix packaging
   fetchFromGitHub,
   fetchYarnDeps,
-  fetchurl,
   lib,
 
   ## Nix packaging tooling
@@ -80,16 +79,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-/EdYMau3I+xgmbU6IuKRa6cNDyvqJLPVgHkPn0yS46I=";
   };
 
-  nodeHeaders = fetchurl {
-    url = "https://www.electronjs.org/headers/v30.1.2/node-v30.1.2-headers.tar.gz";
-    # TODO: Programatise the version used:  ~~~^         ~~~^
-    hash = "sha256-YtDOBBC6rn60rWDRXKBFa1U+p5VUyeYZpijiPBACYdw=";
-  };
-
   env = {
     # DEBUG = "electron-rebuild";
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    npm_config_tarball = "${nodeHeaders}";
+    npm_config_nodedir = "${nodejs}";
   };
 
   nativeBuildInputs = [
