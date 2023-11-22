From: "Massimo Gengarelli" <massimo.gengarelli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedriver: 0.13.0-2 -> 0.14.1
Date: Wed, 22 Nov 2023 09:32:04 +0000
Message-ID: <269147.patch.de6c867013d0@nixpkgs.nixlore.dev>
In-Reply-To: <269147@nixpkgs.nixlore.dev>
References: <269147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269147/commits/de6c867013d02a18411370937e2787b25972a3a9
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedriver/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
index f4087401ea92..57d042173fba 100644
--- a/pkgs/by-name/on/onedriver/package.nix
+++ b/pkgs/by-name/on/onedriver/package.nix
@@ -2,20 +2,20 @@
 , fetchFromGitHub
 , lib
 , pkg-config
-, webkitgtk
+, webkitgtk_4_1
 , glib
 , fuse
 , installShellFiles
 }:
 let
   pname = "onedriver";
-  version = "0.13.0-2";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "jstaf";
     repo = "onedriver";
     rev = "v${version}";
-    hash = "sha256-Bcjgmx9a4pTRhkzR3tbOB6InjvuH71qomv4t+nRNc+w=";
+    hash = "sha256-mA5otgqXQAw2UYUOJaC1zyJuzEu2OS/pxmjJnWsVdxs=";
   };
 in
 buildGoModule {
@@ -23,7 +23,7 @@ buildGoModule {
   vendorHash = "sha256-OOiiKtKb+BiFkoSBUQQfqm4dMfDW3Is+30Kwcdg8LNA=";
 
   nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ webkitgtk glib fuse ];
+  buildInputs = [ webkitgtk_4_1 glib fuse ];
 
   ldflags = [ "-X github.com/jstaf/onedriver/cmd/common.commit=v${version}" ];
 
@@ -34,14 +34,14 @@ buildGoModule {
 
   postInstall = ''
     echo "Running postInstall"
-    install -Dm644 ./resources/onedriver.svg $out/share/icons/onedriver/onedriver.svg
-    install -Dm644 ./resources/onedriver.png $out/share/icons/onedriver/onedriver.png
-    install -Dm644 ./resources/onedriver-128.png $out/share/icons/onedriver/onedriver-128.png
+    install -Dm644 ./pkg/resources/onedriver.svg $out/share/icons/onedriver/onedriver.svg
+    install -Dm644 ./pkg/resources/onedriver.png $out/share/icons/onedriver/onedriver.png
+    install -Dm644 ./pkg/resources/onedriver-128.png $out/share/icons/onedriver/onedriver-128.png
 
-    install -Dm644 ./resources/onedriver.desktop $out/share/applications/onedriver.desktop
+    install -Dm644 ./pkg/resources/onedriver.desktop $out/share/applications/onedriver.desktop
 
     mkdir -p $out/share/man/man1
-    installManPage ./resources/onedriver.1
+    installManPage ./pkg/resources/onedriver.1
 
     substituteInPlace $out/share/applications/onedriver.desktop \
       --replace "/usr/bin/onedriver-launcher" "$out/bin/onedriver-launcher" \
