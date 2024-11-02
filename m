From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trippy: generate shell completions
Date: Sat, 02 Nov 2024 18:55:06 +0000
Message-ID: <353196.patch.b8afe11d8367@nixpkgs.nixlore.dev>
In-Reply-To: <353196@nixpkgs.nixlore.dev>
References: <353196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353196/commits/b8afe11d836703c8d4fe91474baea1d7f4792b15
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/trippy/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/trippy/default.nix b/pkgs/tools/networking/trippy/default.nix
index 22aa10cc84a2..2e4a39565228 100644
--- a/pkgs/tools/networking/trippy/default.nix
+++ b/pkgs/tools/networking/trippy/default.nix
@@ -1,6 +1,8 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
+, installShellFiles
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -14,8 +16,18 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-ArSIeu3u+TUy18rzJvhq0+/qvi5xPZmtQ7rPpwaEx9g=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   cargoHash = "sha256-h1NQQFjtlpQuyTz7AHuAPUe1GxR0Q2yKzow8XB9375U=";
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    local INSTALL="$out/bin/trip"
+    installShellCompletion --cmd trip \
+      --bash <($out/bin/trip --generate bash) \
+      --fish <($out/bin/trip --generate fish) \
+      --zsh <($out/bin/trip --generate zsh)
+  '';
+
   meta = with lib; {
     description = "Network diagnostic tool";
     homepage = "https://trippy.cli.rs";
