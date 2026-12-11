From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bear: 4.2.4 -> 4.3.1
Date: Fri, 11 Dec 2026 12:26:17 +0000
Message-ID: <600769.patch.952971114178@nixpkgs.nixlore.dev>
In-Reply-To: <600769@nixpkgs.nixlore.dev>
References: <600769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600769/commits/952971114178a2dd2adaf826cc60f29261d9a8a9
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/be/bear/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bear/package.nix b/pkgs/by-name/be/bear/package.nix
index eb721a44d1ef..0dede4034891 100644
--- a/pkgs/by-name/be/bear/package.nix
+++ b/pkgs/by-name/be/bear/package.nix
@@ -6,20 +6,21 @@
   installShellFiles,
   lld,
   makeWrapper,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bear";
-  version = "4.2.4";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "rizsotto";
     repo = "bear";
     rev = finalAttrs.version;
-    hash = "sha256-5aiJHO9O7PMDtUpajRrpod5qDiMQPC5zhWxzXgeKb3g=";
+    hash = "sha256-UTs8urDKiSSgLji3wTZMIxlBZgbwZp6TPc4hQ3K2jso=";
   };
 
-  cargoHash = "sha256-nV+exH84tvHOUmzxytAK/rINNKc0u7tBONPVAJRphZo=";
+  cargoHash = "sha256-RKfnfzdFazDxmYHoLe0alJJFSaeQacTVRF1ObE66kjQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --bash completions/bear.bash \
         --fish completions/bear.fish \
         --zsh completions/_bear
+      install -Dm644 completions/bear.elv $out/share/elvish/lib/bear.elv
     ''}
 
     rm $out/bin/generate-completions $out/bin/cdb-compare
@@ -58,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Functional tests use loopback networking.
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool that generates a compilation database for clang tooling";
     mainProgram = "bear";
