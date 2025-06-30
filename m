From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] apko: adjust completion generation to work when cross-compiling
Date: Mon, 30 Jun 2025 16:02:14 +0000
Message-ID: <421282.patch.56eea6911fec@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282/commits/56eea6911fec3c527335d2d24655a37ddd6e0f6a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apko/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index af1e369a93cc..dea7ec686877 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -6,6 +6,7 @@
   writableTmpDirAsHomeHook,
   installShellFiles,
   versionCheckHook,
+  buildPackages,
 }:
 
 buildGoModule (finalAttrs: {
@@ -63,12 +64,20 @@ buildGoModule (finalAttrs: {
     "-skip=TestInitDB_ChainguardDiscovery"
   ];
 
-  postInstall = ''
-    installShellCompletion --cmd apko \
-      --bash <($out/bin/apko completion bash) \
-      --fish <($out/bin/apko completion fish) \
-      --zsh <($out/bin/apko completion zsh)
-  '';
+  postInstall =
+    let
+      apko =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.apko;
+    in
+    ''
+      installShellCompletion --cmd apko \
+        --bash <(${apko}/bin/apko completion bash) \
+        --fish <(${apko}/bin/apko completion fish) \
+        --zsh <(${apko}/bin/apko completion zsh)
+    '';
 
   nativeCheckInstallInputs = [ versionCheckHook ];
   doInstallCheck = true;
