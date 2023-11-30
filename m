From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qrtool: add shell completions and man pages
Date: Thu, 30 Nov 2023 17:21:05 +0000
Message-ID: <271234.patch.3da9fa3ad3bd@nixpkgs.nixlore.dev>
In-Reply-To: <271234@nixpkgs.nixlore.dev>
References: <271234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271234/commits/3da9fa3ad3bdb6b7b3f4917b9bc0d47001de9e12
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrtool/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 182bd1a4ea57..31bc57b89ee3 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , rustPlatform
 , asciidoctor
+, installShellFiles
 }: let
   name = "qrtool";
   version = "0.8.5";
@@ -19,7 +20,17 @@ in rustPlatform.buildRustPackage {
 
   cargoSha256 = "sha256-JOnvlabCr3fZsIIRc2qTjf50Ga83zL8Aoo2sqzMBs7g=";
 
-  nativeBuildInputs = [ asciidoctor ];
+  nativeBuildInputs = [ asciidoctor installShellFiles ];
+
+  postInstall = ''
+    # Built by ./build.rs using `asciidoctor`
+    installManPage ./target/*/release/build/${name}*/out/*.?
+
+    installShellCompletion --cmd ${name} \
+      --bash <($out/bin/${name} --generate-completion bash) \
+      --fish <($out/bin/${name} --generate-completion fish) \
+      --zsh <($out/bin/${name} --generate-completion zsh)
+  '';
 
   meta = with lib; {
     maintainers = with maintainers; [ philiptaron ];
