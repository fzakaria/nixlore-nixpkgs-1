From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yq-go: add updateScript
Date: Thu, 10 Jul 2025 03:43:31 +0000
Message-ID: <423943.patch.d130d6d69f1b@nixpkgs.nixlore.dev>
In-Reply-To: <423943@nixpkgs.nixlore.dev>
References: <423943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423943/commits/d130d6d69f1b80b68434d72bcf461b8ea4209bdc
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq-go/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index 8f17ea5b3977..2f0cd1f882d1 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   runCommand,
   yq-go,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -30,11 +31,14 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/yq shell-completion zsh)
   '';
 
-  passthru.tests = {
-    simple = runCommand "${finalAttrs.pname}-test" { } ''
-      echo "test: 1" | ${yq-go}/bin/yq eval -j > $out
-      [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
-    '';
+  passthru = {
+    tests = {
+      simple = runCommand "${finalAttrs.pname}-test" { } ''
+        echo "test: 1" | ${yq-go}/bin/yq eval -j > $out
+        [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
+      '';
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
