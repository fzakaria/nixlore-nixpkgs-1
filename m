From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] pulumiPackages.pulumi-language-go: update meta
Date: Sun, 16 Feb 2025 15:44:15 +0000
Message-ID: <382594.patch.eb693ca3c454@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594/commits/eb693ca3c454660958e9f8a51996d7b7bea8f1fc
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/pulumi-packages/pulumi-language-go.nix      | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
index 01d1fec500c5..b952cd4d0571 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
@@ -20,10 +20,13 @@ buildGoModule rec {
   # go: inconsistent vendoring in ...
   doCheck = false;
 
-  meta = with lib; {
-    description = "Golang language host plugin for Pulumi";
+  meta = {
+    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/go/";
+    description = "Language host for Pulumi programs written in Go";
+    license = lib.licenses.asl20;
     mainProgram = "pulumi-language-go";
-    homepage = "https://github.com/pulumi/pulumi/tree/master/sdk/go";
-    license = licenses.asl20;
+    maintainers = with lib.maintainers; [
+      tie
+    ];
   };
 }
