From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: add shell completions
Date: Thu, 05 Dec 2024 17:50:18 +0000
Message-ID: <362139.patch.81e6459faa77@nixpkgs.nixlore.dev>
In-Reply-To: <362139@nixpkgs.nixlore.dev>
References: <362139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362139/commits/81e6459faa779904cc0c50b6d7a6bcd5104c90aa
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The completion feature was introduced in version 0.39.0

- https://github.com/dprint/dprint/releases/tag/0.39.0
- https://github.com/dprint/dprint/commit/717546b0d7268f3b95b0047ca4a941cc94125dc2
---
 pkgs/by-name/dp/dprint/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 5cf6abe3633c..6cfb7183c78e 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchCrate,
   rustPlatform,
+  installShellFiles,
   testers,
   nix-update-script,
   dprint,
@@ -23,6 +24,18 @@ rustPlatform.buildRustPackage rec {
   # every commit upstream on GitHub Actions
   doCheck = false;
 
+  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export DPRINT_CACHE_DIR="$(mktemp -d)"
+    installShellCompletion --cmd dprint \
+      --bash <($out/bin/dprint completions bash) \
+      --zsh <($out/bin/dprint completions zsh) \
+      --fish <($out/bin/dprint completions fish)
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       inherit version;
