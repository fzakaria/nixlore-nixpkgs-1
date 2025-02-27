From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-atlas-cli: merge with previous init pr
Date: Thu, 27 Feb 2025 03:56:47 +0000
Message-ID: <385465.patch.297dac57387f@nixpkgs.nixlore.dev>
In-Reply-To: <385465@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465/commits/297dac57387f61857c5dd8159d100b7466f70ecb
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update homepage
- add changelog
---
 pkgs/by-name/mo/mongodb-atlas-cli/package.nix | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
index 949160710bda..faf0045737d3 100644
--- a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
+++ b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
@@ -1,7 +1,8 @@
 {
+  stdenv,
+  fetchFromGitHub,
   lib,
   buildGoModule,
-  fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   testers,
@@ -12,15 +13,15 @@ buildGoModule rec {
   pname = "mongodb-atlas-cli";
   version = "1.46.2";
 
-  vendorHash = "sha256-z42tJJD/iK9GDnYxdeMYogaMviGABizxX9fdWL8vVik=";
-
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongodb-atlas-cli";
-    rev = "refs/tags/atlascli/v${version}";
-    sha256 = "sha256-yg6GSG4TXPj4n8s4TK/i7NveJXMAQczONSrLn39PKVI=";
+    tag = "refs/tags/atlascli/v${version}";
+    hash = "sha256-yg6GSG4TXPj4n8s4TK/i7NveJXMAQczONSrLn39PKVI=";
   };
 
+  vendorHash = "sha256-z42tJJD/iK9GDnYxdeMYogaMviGABizxX9fdWL8vVik=";
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
@@ -30,7 +31,9 @@ buildGoModule rec {
     "-X github.com/mongodb/mongodb-atlas-cli/atlascli/internal/version.Version=v${version}"
   ];
 
-  postInstall = ''
+  subPackages = [ "cmd/atlas" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd atlas \
       --bash <($out/bin/atlas completion bash) \
       --fish <($out/bin/atlas completion fish) \
@@ -48,10 +51,14 @@ buildGoModule rec {
   };
 
   meta = {
-    homepage = "https://www.mongodb.com/try/download/shell";
     description = "CLI utility to manage MongoDB Atlas from the terminal";
-    maintainers = with lib.maintainers; [ aduh95 ];
+    homepage = "https://github.com/mongodb/mongodb-atlas-cli";
+    changelog = "https://www.mongodb.com/docs/atlas/cli/current/atlas-cli-changelog/#atlas-cli-${version}";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      aduh95
+      iamanaws
+    ];
     mainProgram = "atlas";
   };
 }
