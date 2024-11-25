From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rbw: nix-fmt rfc style
Date: Mon, 25 Nov 2024 06:21:40 +0000
Message-ID: <358894.patch.e18aee47b356@nixpkgs.nixlore.dev>
In-Reply-To: <358894@nixpkgs.nixlore.dev>
References: <358894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358894/commits/e18aee47b356f621c9dac8fdbd8c66b56f7ef222
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 96 +++++++++++++++++----------------
 1 file changed, 51 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 5f9419cf5ac7..9d7566c7d314 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -1,26 +1,26 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchzip
-, openssl
-, pkg-config
-, installShellFiles
-, darwin
-, bash
-
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchzip,
+  openssl,
+  pkg-config,
+  installShellFiles,
+  darwin,
+  bash,
   # rbw-fzf
-, withFzf ? false
-, fzf
-, perl
+  withFzf ? false,
+  fzf,
+  perl,
 
   # rbw-rofi
-, withRofi ? false
-, rofi
-, xclip
+  withRofi ? false,
+  rofi,
+  xclip,
 
   # pass-import
-, withPass ? false
-, pass
+  withPass ? false,
+  pass,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,39 +38,45 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
-  buildInputs = [ bash ] # for git-credential-rbw
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk_11_0.frameworks.Security
-    darwin.apple_sdk_11_0.frameworks.AppKit
-  ];
+  buildInputs =
+    [ bash ] # for git-credential-rbw
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk_11_0.frameworks.Security
+      darwin.apple_sdk_11_0.frameworks.AppKit
+    ];
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
     export OPENSSL_INCLUDE_DIR="${openssl.dev}/include"
     export OPENSSL_LIB_DIR="${lib.getLib openssl}/lib"
   '';
 
-  postInstall = ''
-    install -Dm755 -t $out/bin bin/git-credential-rbw
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd rbw \
-      --bash <($out/bin/rbw gen-completions bash) \
-      --fish <($out/bin/rbw gen-completions fish) \
-      --zsh <($out/bin/rbw gen-completions zsh)
-  '' + lib.optionalString withFzf ''
-    install -Dm755 -t $out/bin bin/rbw-fzf
-    substituteInPlace $out/bin/rbw-fzf \
-      --replace fzf ${fzf}/bin/fzf \
-      --replace perl ${perl}/bin/perl
-  '' + lib.optionalString withRofi ''
-    install -Dm755 -t $out/bin bin/rbw-rofi
-    substituteInPlace $out/bin/rbw-rofi \
-      --replace rofi ${rofi}/bin/rofi \
-      --replace xclip ${xclip}/bin/xclip
-  '' + lib.optionalString withPass ''
-    install -Dm755 -t $out/bin bin/pass-import
-    substituteInPlace $out/bin/pass-import \
-      --replace pass ${pass}/bin/pass
-  '';
+  postInstall =
+    ''
+      install -Dm755 -t $out/bin bin/git-credential-rbw
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd rbw \
+        --bash <($out/bin/rbw gen-completions bash) \
+        --fish <($out/bin/rbw gen-completions fish) \
+        --zsh <($out/bin/rbw gen-completions zsh)
+    ''
+    + lib.optionalString withFzf ''
+      install -Dm755 -t $out/bin bin/rbw-fzf
+      substituteInPlace $out/bin/rbw-fzf \
+        --replace fzf ${fzf}/bin/fzf \
+        --replace perl ${perl}/bin/perl
+    ''
+    + lib.optionalString withRofi ''
+      install -Dm755 -t $out/bin bin/rbw-rofi
+      substituteInPlace $out/bin/rbw-rofi \
+        --replace rofi ${rofi}/bin/rofi \
+        --replace xclip ${xclip}/bin/xclip
+    ''
+    + lib.optionalString withPass ''
+      install -Dm755 -t $out/bin bin/pass-import
+      substituteInPlace $out/bin/pass-import \
+        --replace pass ${pass}/bin/pass
+    '';
 
   meta = with lib; {
     description = "Unofficial command line client for Bitwarden";
