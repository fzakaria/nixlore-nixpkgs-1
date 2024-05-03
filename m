From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codeberg-cli: 0.3.5 -> 0.4.0
Date: Fri, 03 May 2024 05:47:19 +0000
Message-ID: <308721.patch.7ad57dac8040@nixpkgs.nixlore.dev>
In-Reply-To: <308721@nixpkgs.nixlore.dev>
References: <308721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308721/commits/7ad57dac8040632c53fb093584d36627c9f82e09
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reformat and update to `finalAttrs` style
---
 .../codeberg-cli/default.nix                  | 84 +++++++++++--------
 1 file changed, 47 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
index ae63280f7ee7..8ece876ca595 100644
--- a/pkgs/applications/version-management/codeberg-cli/default.nix
+++ b/pkgs/applications/version-management/codeberg-cli/default.nix
@@ -1,43 +1,53 @@
-{ lib
-, CoreServices
-, Security
-, fetchFromGitea
-, installShellFiles
-, openssl
-, pkg-config
-, rustPlatform
-, stdenv
+{
+  lib,
+  CoreServices,
+  Security,
+  fetchFromGitea,
+  installShellFiles,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
 }:
-rustPlatform.buildRustPackage rec {
-  pname = "codeberg-cli";
-  version = "0.3.5";
+rustPlatform.buildRustPackage (
+  finalAttrs: {
+    pname = "codeberg-cli";
+    version = "0.4.0";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "RobWalt";
-    repo = "codeberg-cli";
-    rev = "v${version}";
-    hash = "sha256-KjH78yqfZoN24TBYyFZuxf7z9poRov0uFYQ8+eq9p/o=";
-  };
+    src = fetchFromGitea {
+      domain = "codeberg.org";
+      owner = "RobWalt";
+      repo = "codeberg-cli";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-g5V3Noqh7Y9v/t/dt7n45/NblqNtpZCKELPc9DOkb8A=";
+    };
 
-  cargoHash = "sha256-RE4Zwa5vUWPc42w5GaaYkS6fLIbges1fAsOUuwqR2ag=";
-  nativeBuildInputs = [ pkg-config installShellFiles ];
+    cargoHash = "sha256-zTg/3PcFWzBmKZA7lRIpM3P03d1qpNVBczqWFbnxpic=";
+    nativeBuildInputs = [
+      pkg-config
+      installShellFiles
+    ];
 
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
+    buildInputs =
+      [ openssl ]
+      ++ lib.optionals stdenv.isDarwin [
+        CoreServices
+        Security
+      ];
 
-  postInstall = ''
-    installShellCompletion --cmd berg \
-      --bash <($out/bin/berg completion bash) \
-      --fish <($out/bin/berg completion fish) \
-      --zsh <($out/bin/berg completion zsh)
-  '';
+    postInstall = ''
+      installShellCompletion --cmd berg \
+        --bash <($out/bin/berg completion bash) \
+        --fish <($out/bin/berg completion fish) \
+        --zsh <($out/bin/berg completion zsh)
+    '';
 
-  meta = with lib; {
-    description = "CLI Tool for Codeberg similar to gh and glab";
-    homepage = "https://codeberg.org/RobWalt/codeberg-cli";
-    license = with licenses; [ agpl3Plus ];
-    maintainers = with maintainers; [ robwalt ];
-    mainProgram = "berg";
-  };
-}
+    meta = with lib; {
+      description = "CLI Tool for Codeberg similar to gh and glab";
+      homepage = "https://codeberg.org/RobWalt/codeberg-cli";
+      license = with licenses; [ agpl3Plus ];
+      maintainers = with maintainers; [ robwalt ];
+      mainProgram = "berg";
+    };
+  }
+)
