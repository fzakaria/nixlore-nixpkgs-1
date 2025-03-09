From: "ede1998" <online@erik-hennig.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fclones: add shell completions
Date: Sun, 09 Mar 2025 17:38:42 +0000
Message-ID: <388479.patch.56efdfb9b95e@nixpkgs.nixlore.dev>
In-Reply-To: <388479@nixpkgs.nixlore.dev>
References: <388479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388479/commits/56efdfb9b95e1c957f859907d6e8d006f0adf316
X-GitHub-Login: ede1998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fclones/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
index 8f896ec44cae..3d85c7bee433 100644
--- a/pkgs/tools/misc/fclones/default.nix
+++ b/pkgs/tools/misc/fclones/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   stdenv,
   darwin,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,6 +24,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk_11_0.frameworks.AppKit
   ];
+  nativeBuildInputs = [ installShellFiles ];
 
   # device::test_physical_device_name test fails on Darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -32,6 +34,15 @@ rustPlatform.buildRustPackage rec {
     "--skip=cache::test::return_none_if_different_transform_was_used"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # setting PATH required so completion script doesn't use full path
+    export PATH="$PATH:$out/bin"
+    installShellCompletion --cmd $pname \
+      --bash <(fclones complete bash) \
+      --fish <(fclones complete fish) \
+      --zsh <(fclones complete zsh)
+  '';
+
   meta = with lib; {
     description = "Efficient Duplicate File Finder and Remover";
     homepage = "https://github.com/pkolaczk/fclones";
