From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddosify: 1.0.6 -> 2.6.0
Date: Mon, 21 Apr 2025 16:58:40 +0000
Message-ID: <400560.patch.cd74b6e7666c@nixpkgs.nixlore.dev>
In-Reply-To: <400560@nixpkgs.nixlore.dev>
References: <400560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400560/commits/cd74b6e7666c418305240f5a836b0402e9d0808d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddosify/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/dd/ddosify/package.nix b/pkgs/by-name/dd/ddosify/package.nix
index e77ce0e5c8b2..d94b7f286067 100644
--- a/pkgs/by-name/dd/ddosify/package.nix
+++ b/pkgs/by-name/dd/ddosify/package.nix
@@ -2,25 +2,28 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ddosify";
-  version = "1.0.6";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "ddosify";
     repo = "ddosify";
-    tag = "v${version}";
-    hash = "sha256-5K/qXtdlDC09dEjRwYvoh9SapGLNmvywDMiNdwZDDTQ=";
+    tag = "selfhosted-${finalAttrs.version}";
+    hash = "sha256-EPbpBCSaUVVhxGlj7gRqwHLuj5p6563iiARqkEjA6Rk=";
   };
 
   vendorHash = "sha256-Wg4JzA2aEwNBsDrkauFUb9AS38ITLBGex9QHzDcdpoM=";
 
+  sourceRoot = "${finalAttrs.src.name}/ddosify_engine";
+
   ldflags = [
     "-s"
     "-w"
-    "-X=main.GitVersion=${version}"
+    "-X=main.GitVersion=${finalAttrs.version}"
     "-X=main.GitCommit=unknown"
     "-X=main.BuildDate=unknown"
   ];
@@ -30,16 +33,16 @@ buildGoModule rec {
 
   doInstallCheck = true;
 
-  installCheckPhase = ''
-    $out/bin/ddosify -version | grep ${version} > /dev/null
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "-version";
 
-  meta = with lib; {
+  meta = {
     description = "High-performance load testing tool, written in Golang";
     mainProgram = "ddosify";
     homepage = "https://ddosify.com/";
-    changelog = "https://github.com/ddosify/ddosify/releases/tag/v${version}";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ bryanasdev000 ];
+    changelog = "https://github.com/ddosify/ddosify/releases/tag/selfhosted-${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ bryanasdev000 ];
   };
-}
+})
