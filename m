From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] koji: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:49 +0000
Message-ID: <406679.patch.28f7dee74106@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/28f7dee741061a35e10d8e90aa615bfbdfa6503a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koji/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ko/koji/package.nix b/pkgs/by-name/ko/koji/package.nix
index 42f605d553c1..950fca07bf18 100644
--- a/pkgs/by-name/ko/koji/package.nix
+++ b/pkgs/by-name/ko/koji/package.nix
@@ -9,6 +9,7 @@
   openssl,
   gitMinimal,
   writableTmpDirAsHomeHook,
+  gitSetupHook,
   installShellFiles,
   versionCheckHook,
 }:
@@ -42,13 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     gitMinimal
     writableTmpDirAsHomeHook
+    gitSetupHook
   ];
 
-  preCheck = ''
-    git config --global user.name 'nix-user'
-    git config --global user.email 'nix-user@example.com'
-  '';
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd koji \
       --bash <($out/bin/koji completions bash) \
