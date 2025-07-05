From: "aileot" <46470475+aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gibo: use versionCheckHook
Date: Sat, 05 Jul 2025 09:32:00 +0000
Message-ID: <422670.patch.9a036b3b3666@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670/commits/9a036b3b3666302f86b98fed045f447950c80299
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `writableTmpDirAsHomeHook` with `$HOME` is necessary to pass
the version check; `gibo` requires either `$XDG_CACHE_HOME` or `$HOME`,
none of which are otherwise defined in running `versionCheckHook`, to
store `gibo`'s boilerplate caches.

https://github.com/NixOS/nixpkgs/pull/422670#pullrequestreview-3021069843

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/by-name/gi/gibo/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index 06531674971b..f1b736f95658 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -3,7 +3,9 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "gibo";
@@ -35,11 +37,13 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/gibo completion zsh)
   '';
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/gibo version | grep -F "${finalAttrs.version}"
-    runHook postInstallCheck
-  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   passthru.updateScript = nix-update-script { };
 
