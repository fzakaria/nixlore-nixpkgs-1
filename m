From: "giantdwarf" <bryce.hoehn@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tiny-dfr to v0.3.5
Date: Sun, 13 Jul 2025 03:49:40 +0000
Message-ID: <424726.patch.715f5c2fea2a@nixpkgs.nixlore.dev>
In-Reply-To: <424726@nixpkgs.nixlore.dev>
References: <424726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424726/commits/715f5c2fea2a0c9b66d6adb26d2979695a1ef7ae
X-GitHub-Login: bryce-hoehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last update to this Nix does not work due to this bug in older versions: https://github.com/AsahiLinux/tiny-dfr/issues/62

The issue was patched in v0.3.4, but the tiny-dfr maintainer stopped uploading individual releases and instead has just been using tags, which is probably why this was not found sooner. Anyway, this fixes my issue on my M1 Macbook Pro running NixOS.
---
 pkgs/by-name/ti/tiny-dfr/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
index d2c08048e477..d387905229ba 100644
--- a/pkgs/by-name/ti/tiny-dfr/package.nix
+++ b/pkgs/by-name/ti/tiny-dfr/package.nix
@@ -7,6 +7,7 @@
   gdk-pixbuf,
   glib,
   libinput,
+  librsvg,
   libxml2,
   pango,
   udev,
@@ -15,17 +16,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tiny-dfr";
-  version = "0.3.2";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "WhatAmISupposedToPutHere";
     repo = "tiny-dfr";
     rev = "v${version}";
-    hash = "sha256-5u5jyoDEt7aMs8/8QrhrUrUzFJJCNayqbN2WrMhUCV4=";
+    hash = "sha256-G4OeYZH3VF6fKWxHYLTmwzQmQ4JupgYNH/6aJSgINvg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-9UlH2W8wNzdZJxIgOafGylliS2RjaBlpirxSWHJ/SIQ=";
+  cargoHash = "sha256-/PtoAc2ZNJfW5gegcFQAAlEmjSMysZ+QebVfHtW35Nk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage rec {
     gdk-pixbuf
     glib
     libinput
+    librsvg
     libxml2
     pango
     udev
