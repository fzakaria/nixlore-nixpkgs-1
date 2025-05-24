From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-cli: enable postInstall of shell completions
Date: Sat, 24 May 2025 22:50:26 +0000
Message-ID: <410652.patch.45c1a1d1e044@nixpkgs.nixlore.dev>
In-Reply-To: <410652@nixpkgs.nixlore.dev>
References: <410652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410652/commits/45c1a1d1e04417cd96685f8314510abb0ceaedd2
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-cli/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sso-cli/package.nix b/pkgs/by-name/aw/aws-sso-cli/package.nix
index c46a6230b9da..af8ceb32ed51 100644
--- a/pkgs/by-name/aw/aws-sso-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sso-cli/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   getent,
+  installShellFiles,
   lib,
   makeWrapper,
   stdenv,
@@ -19,17 +20,27 @@ buildGoModule rec {
   };
   vendorHash = "sha256-SNMU7qDfLRGUSLjzrJHtIMgbcRc2DxXwWEUaUEY6PME=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   ldflags = [
     "-X main.Version=${version}"
     "-X main.Tag=nixpkgs"
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/aws-sso \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-  '';
+  postInstall =
+    ''
+      wrapProgram $out/bin/aws-sso \
+        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd aws-sso \
+        --bash <($out/bin/aws-sso setup completions --source --shell=bash) \
+        --fish <($out/bin/aws-sso setup completions --source --shell=fish) \
+        --zsh <($out/bin/aws-sso setup completions --source --shell=zsh)
+    '';
 
   nativeCheckInputs = [ getent ];
 
