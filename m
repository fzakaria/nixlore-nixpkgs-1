From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] apko: move version check to versionCheckHook
Date: Mon, 30 Jun 2025 16:02:12 +0000
Message-ID: <421282.patch.3c7c5d868bd5@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282/commits/3c7c5d868bd56b90051368427fbfa84d56225e45
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apko/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index d3a01f51b2df..078c006ab8aa 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -69,15 +70,9 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/apko completion zsh)
   '';
 
+  nativeCheckInstallInputs = [ versionCheckHook ];
   doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/apko --help
-    $out/bin/apko version 2>&1 | grep "v${finalAttrs.version}"
-
-    runHook postInstallCheck
-  '';
+  versionCheckProgramArg = "version";
 
   meta = with lib; {
     homepage = "https://apko.dev/";
