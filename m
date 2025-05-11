From: "thiloho" <123883702+thiloho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] archtika: remove package
Date: Sun, 11 May 2025 14:40:09 +0000
Message-ID: <406192.patch.5a61ef16e63b@nixpkgs.nixlore.dev>
In-Reply-To: <406192@nixpkgs.nixlore.dev>
References: <406192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406192/commits/5a61ef16e63b0c360734b865b3872fa0a8a8c2e8
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archtika/package.nix | 65 ----------------------------
 1 file changed, 65 deletions(-)
 delete mode 100644 pkgs/by-name/ar/archtika/package.nix

diff --git a/pkgs/by-name/ar/archtika/package.nix b/pkgs/by-name/ar/archtika/package.nix
deleted file mode 100644
index 51d948b6c7d3..000000000000
--- a/pkgs/by-name/ar/archtika/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildNpmPackage,
-  importNpmLock,
-  symlinkJoin,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-let
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "archtika";
-    repo = "archtika";
-    tag = "v${version}";
-    hash = "sha256-GffYAtLs12v2Lt1WoKJOG5dZsmzDcySZKFBQwCT9nnY=";
-  };
-
-  web = buildNpmPackage {
-    name = "web-app";
-    src = "${src}/web-app";
-    npmDepsHash = "sha256-2udi8vLLvdoZxIyRKLOCfEpEMsooxsIrM1wiua1QPAI=";
-    npmFlags = [ "--legacy-peer-deps" ];
-    installPhase = ''
-      mkdir -p $out/web-app
-      cp package.json $out/web-app
-      cp -r node_modules $out/web-app
-      cp -r build/* $out/web-app
-      cp -r template-styles $out/web-app
-    '';
-  };
-
-  api = stdenv.mkDerivation {
-    name = "api";
-    src = "${src}/rest-api";
-    installPhase = ''
-      mkdir -p $out/rest-api/db/migrations
-      cp -r db/migrations/* $out/rest-api/db/migrations
-    '';
-  };
-in
-symlinkJoin {
-  pname = "archtika";
-  inherit version;
-
-  paths = [
-    web
-    api
-  ];
-
-  passthru = {
-    inherit src web;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Modern, performant and lightweight CMS";
-    homepage = "https://archtika.com";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.thiloho ];
-    platforms = lib.platforms.unix;
-  };
-}
