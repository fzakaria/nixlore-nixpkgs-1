From: "Rohit Singh" <rsrohitsingh682@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixci: 0.5.0 -> 1.0.0
Date: Wed, 24 Jul 2024 12:43:28 +0000
Message-ID: <329645.patch.991fbf2f1061@nixpkgs.nixlore.dev>
In-Reply-To: <329645@nixpkgs.nixlore.dev>
References: <329645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329645/commits/991fbf2f1061b0f1dc1ee3ac7661a704bae4985a
X-GitHub-Login: sinrohit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixci/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
index e84e21f4c83f..e8e1c5f89c7e 100644
--- a/pkgs/tools/nix/nixci/default.nix
+++ b/pkgs/tools/nix/nixci/default.nix
@@ -8,21 +8,23 @@
 , Security
 , SystemConfiguration
 , IOKit
+, installShellFiles
+, nix
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "nixci";
-  version = "0.5.0";
+  version = "1.0.0";
 
   src = fetchCrate {
     inherit version;
     pname = "nixci";
-    hash = "sha256-XbPXS29zqg+pOs/JRRB2bRPdMTDy/oKLM41UomSZTN0=";
+    hash = "sha256-49I09hXYoVo6vzv1b6mkeiFwzfj6g1SkXTL/tCEdOYc=";
   };
 
-  cargoHash = "sha256-+ed/XsEAwp7bsZOb+bOailpgSFnKvwoHR0QptnGeulk=";
+  cargoHash = "sha256-trmWeYJNev7jYJtGp9XR/emmQiiI94NM0cPFrAuD7m0=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config installShellFiles nix ];
 
   buildInputs = lib.optionals stdenv.isLinux [
     openssl
@@ -32,6 +34,13 @@ rustPlatform.buildRustPackage rec {
     SystemConfiguration
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd nixci \
+      --bash <($out/bin/nixci completion bash) \
+      --fish <($out/bin/nixci completion fish) \
+      --zsh <($out/bin/nixci completion zsh)
+  '';
+
   # The rust program expects an environment (at build time) that points to the
   # devour-flake flake.
   env.DEVOUR_FLAKE = fetchFromGitHub {
