From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: fails to launch on x86 linux
Date: Mon, 24 Feb 2025 22:54:19 +0000
Message-ID: <384743.c2679864260@nixpkgs.nixlore.dev>
In-Reply-To: <384743@nixpkgs.nixlore.dev>
References: <384743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384743#issuecomment-2679864260
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building keytar against the correct nodejs version (the one from electron) seems to fix it:

```diff
diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
index 4b9411b8f75f..98e88fd8af84 100644
--- a/pkgs/by-name/el/element-desktop/keytar/default.nix
+++ b/pkgs/by-name/el/element-desktop/keytar/default.nix
@@ -10,10 +10,21 @@
   xcbuild,
   fetchNpmDeps,
   npmHooks,
+  electron_33,
+  buildPackages,
+  runCommand
 }:
 
 let
   pinData = lib.importJSON ./pin.json;
+  npmHooks = buildPackages.npmHooks.override {
+    nodejs = runCommand "electron-headers" {
+      passthru.version = electron_33.version;
+    } ''
+      mkdir -p $out
+      tar -C $out --strip-components=1 -xvf ${electron_33.headers}
+    '';
+  };
 
 in
 stdenv.mkDerivation rec {
