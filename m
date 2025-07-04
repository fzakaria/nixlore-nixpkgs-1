From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlist: avoid using emulator for completions
Date: Fri, 04 Jul 2025 12:50:36 +0000
Message-ID: <422409.patch.2f0e31f77ab6@nixpkgs.nixlore.dev>
In-Reply-To: <422409@nixpkgs.nixlore.dev>
References: <422409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422409/commits/2f0e31f77ab65d9cfb8eedb7de2845f4bcbf0f94
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlist/package.nix | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 515b7d9b479a..818b49426bbf 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   fetchFromGitHub,
   callPackage,
-  buildPackages,
   installShellFiles,
   versionCheckHook,
   fuse,
@@ -71,20 +70,15 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-    let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    in
-    ''
-      installShellCompletion --cmd OpenList \
-        --bash <(${emulator} $out/bin/OpenList completion bash) \
-        --fish <(${emulator} $out/bin/OpenList completion fish) \
-        --zsh <(${emulator} $out/bin/OpenList completion zsh)
-
-      mkdir $out/share/powershell/ -p
-      ${emulator} $out/bin/OpenList completion powershell > $out/share/powershell/OpenList.Completion.ps1
-    ''
-  );
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd OpenList \
+      --bash <($out/bin/OpenList completion bash) \
+      --fish <($out/bin/OpenList completion fish) \
+      --zsh <($out/bin/OpenList completion zsh)
+
+    mkdir $out/share/powershell/ -p
+    $out/bin/OpenList completion powershell > $out/share/powershell/OpenList.Completion.ps1
+  '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
