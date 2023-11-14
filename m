From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] qrtool: use `rustPlatform.buildRustPackage rec {`
Date: Tue, 14 Nov 2023 04:23:47 +0000
Message-ID: <267356.patch.6c734c413f67@nixpkgs.nixlore.dev>
In-Reply-To: <267356@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356/commits/6c734c413f672ef4d190df7c3b4d068860dc66cf
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than `let ... in` syntax per feedback from @atalii
---
 pkgs/by-name/qr/qrtool/package.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 31bc57b89ee3..6c9bd6982fd4 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -4,16 +4,15 @@
 , rustPlatform
 , asciidoctor
 , installShellFiles
-}: let
-  name = "qrtool";
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "qrtool";
   version = "0.8.5";
-in rustPlatform.buildRustPackage {
-  pname = name;
-  inherit version;
 
   src = fetchFromGitHub {
     owner = "sorairolake";
-    repo = name;
+    repo = "qrtool";
     rev = "v${version}";
     sha256 = "sha256-jrvNZGO1VIDo6Mz3NKda1C7qZUtF9T00CAFK8yoGWjc=";
   };
@@ -24,20 +23,20 @@ in rustPlatform.buildRustPackage {
 
   postInstall = ''
     # Built by ./build.rs using `asciidoctor`
-    installManPage ./target/*/release/build/${name}*/out/*.?
+    installManPage ./target/*/release/build/qrtool*/out/*.?
 
-    installShellCompletion --cmd ${name} \
-      --bash <($out/bin/${name} --generate-completion bash) \
-      --fish <($out/bin/${name} --generate-completion fish) \
-      --zsh <($out/bin/${name} --generate-completion zsh)
+    installShellCompletion --cmd qrtool \
+      --bash <($out/bin/qrtool --generate-completion bash) \
+      --fish <($out/bin/qrtool --generate-completion fish) \
+      --zsh <($out/bin/qrtool --generate-completion zsh)
   '';
 
   meta = with lib; {
     maintainers = with maintainers; [ philiptaron ];
-    description = "An utility for encoding or decoding QR code";
+    description = "A utility for encoding and decoding QR code images";
     license = licenses.asl20;
-    homepage = "https://sorairolake.github.io/${name}/book/index.html";
-    changelog = "https://sorairolake.github.io/${name}/book/changelog.html";
-    mainProgram = name;
+    homepage = "https://sorairolake.github.io/qrtool/book/index.html";
+    changelog = "https://sorairolake.github.io/qrtool/book/changelog.html";
+    mainProgram = "qrtool";
   };
 }
