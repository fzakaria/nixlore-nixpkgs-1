From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] func: 1.10.0 -> 1.16.2
Date: Thu, 24 Apr 2025 00:00:31 +0000
Message-ID: <401272.patch.1b98d9de85ec@nixpkgs.nixlore.dev>
In-Reply-To: <401272@nixpkgs.nixlore.dev>
References: <401272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401272/commits/1b98d9de85ecee4f1b143e6c758379046ee20561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knative/func/compare/knative-v1.10.0...knative-v1.16.2

Changelog: https://github.com/knative/func/releases/tag/knative-v1.16.2
---
 pkgs/by-name/fu/func/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fu/func/package.nix b/pkgs/by-name/fu/func/package.nix
index 0d6f02a69548..4388fe81487a 100644
--- a/pkgs/by-name/fu/func/package.nix
+++ b/pkgs/by-name/fu/func/package.nix
@@ -7,25 +7,26 @@
   func,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "func";
-  version = "1.10.0";
+  version = "1.16.2";
 
   src = fetchFromGitHub {
     owner = "knative";
     repo = "func";
-    rev = "knative-v${version}";
-    hash = "sha256-x/SrRkgeLvjcd9LNgMGOf5TLU1GXpjY2Z2MyxrBZckc=";
+    tag = "knative-v${finalAttrs.version}";
+    hash = "sha256-nbS7X5WPu+WBtPUKShE5aWve5m2gw2naQQzNeG7pbGM=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-Gn+nyck/VOwf8iKPeyLvsPWOpfdN/maUcQOLFAU0oic=";
 
   subPackages = [ "cmd/func" ];
 
   ldflags = [
-    "-X main.vers=v${version}"
+    "-X knative.dev/func/pkg/app.vers=v${finalAttrs.version}"
     "-X main.date=19700101T000000Z"
-    "-X main.hash=${version}"
+    "-X knative.dev/func/pkg/app.hash=${finalAttrs.version}"
+    "-X knative.dev/func/pkg/app.kver=${finalAttrs.src.tag}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -39,15 +40,15 @@ buildGoModule rec {
   passthru.tests.version = testers.testVersion {
     package = func;
     command = "func version";
-    version = "v${version}";
+    version = "v${finalAttrs.version}";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Knative client library and CLI for creating, building, and deploying Knative Functions";
     mainProgram = "func";
     homepage = "https://github.com/knative/func";
-    changelog = "https://github.com/knative/func/releases/tag/knative-v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ maxwell-lt ];
+    changelog = "https://github.com/knative/func/releases/tag/knative-v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ maxwell-lt ];
   };
-}
+})
