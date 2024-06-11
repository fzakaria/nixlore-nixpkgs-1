From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_woodpecker-pipeline-transform:_0.1.1_=E2=86=92_0.2.?= =?utf-8?q?0?=
Date: Tue, 11 Jun 2024 09:36:14 +0000
Message-ID: <319028.patch.6a83951e8a77@nixpkgs.nixlore.dev>
In-Reply-To: <319028@nixpkgs.nixlore.dev>
References: <319028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319028/commits/6a83951e8a77cab1db686a3c8a5b7836d1f46736
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker-pipeline-transform/default.nix | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix
index af05fafea40b..eee03a11d923 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix
@@ -1,23 +1,31 @@
-{ lib, buildGoModule, fetchFromGitea }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
 buildGoModule rec {
   pname = "woodpecker-pipeline-transform";
-  version = "0.1.1";
+  version = "0.2.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lafriks";
     repo = "woodpecker-pipeline-transform";
     rev = "v${version}";
-    sha256 = "sha256-tWDMbOkajZ3BB32Vl630EZrY+Owm72MD2Z2JjMucVkI=";
+    sha256 = "sha256-ngtpWjbL/ccmKTNQdL3osduELYSxcOu5z5UtqclNNSY=";
   };
 
-  vendorHash = "sha256-qKzGALMagf6QHeLdABfNGG4f/3K/F6CjVYjOJtyTNoM=";
+  vendorHash = "sha256-SZxFsn187UWZqaxwMDdzAmfpRLZSCIpbsAI1mAu7Z6w=";
 
-  meta = with lib; {
+  meta = {
     description = "Utility to convert different pipelines to Woodpecker CI pipelines";
+    changelog = "https://codeberg.org/lafriks/woodpecker-pipeline-transform/src/tag/v${version}";
     homepage = "https://codeberg.org/lafriks/woodpecker-pipeline-transform";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "pipeline-convert";
-    maintainers = with maintainers; [ ambroisie ];
+    maintainers = with lib.maintainers; [
+      ambroisie
+      luftmensch-luftmensch
+    ];
   };
 }
