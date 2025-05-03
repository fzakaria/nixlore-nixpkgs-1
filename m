From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] metal-cli: use `versionCheckHook`
Date: Sat, 03 May 2025 20:59:10 +0000
Message-ID: <404005.patch.21d9d56c17a3@nixpkgs.nixlore.dev>
In-Reply-To: <404005@nixpkgs.nixlore.dev>
References: <404005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404005/commits/21d9d56c17a3f3a7ade2189d0ac71134332ed78a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metal-cli/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/me/metal-cli/package.nix b/pkgs/by-name/me/metal-cli/package.nix
index b13d6bb0d162..3f1e570e567d 100644
--- a/pkgs/by-name/me/metal-cli/package.nix
+++ b/pkgs/by-name/me/metal-cli/package.nix
@@ -3,16 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "metal-cli";
   version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "equinix";
-    repo = pname;
-    rev = "v${version}";
+    repo = "metal-cli";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+hpsGFZHuVhh+fKVcap0vhoUmRs3xPgUwW8SD56m6uI=";
   };
 
@@ -21,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/equinix/metal-cli/cmd.Version=${version}"
+    "-X github.com/equinix/metal-cli/cmd.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [
@@ -38,21 +39,20 @@ buildGoModule rec {
   doCheck = false;
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/metal";
+  versionCheckProgramArg = "--version";
 
-  installCheckPhase = ''
-    $out/bin/metal --version | grep ${version}
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "Official Equinix Metal CLI";
     homepage = "https://github.com/equinix/metal-cli/";
-    changelog = "https://github.com/equinix/metal-cli/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/equinix/metal-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       Br1ght0ne
       nshalman
       teutat3s
     ];
     mainProgram = "metal";
   };
-}
+})
