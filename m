From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lipo-go: use finalAttrs style
Date: Sun, 04 May 2025 12:33:34 +0000
Message-ID: <404106.patch.c3b6a251e54d@nixpkgs.nixlore.dev>
In-Reply-To: <404106@nixpkgs.nixlore.dev>
References: <404106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404106/commits/c3b6a251e54d13fd6c589c86f3236988c183d683
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lipo-go/package.nix | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
index bb57a067071e..3375419968d6 100644
--- a/pkgs/by-name/li/lipo-go/package.nix
+++ b/pkgs/by-name/li/lipo-go/package.nix
@@ -2,37 +2,26 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  ast-grep,
   versionCheckHook,
   nix-update-script,
   lipo-go,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "lipo-go";
   version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "konoui";
     repo = "lipo";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-V1KlgCNKvxnY/B8cmiWFdXzHH6k6VmhNMIta3nckXtA=";
   };
   vendorHash = "sha256-7M6CRxJd4fgYQLJDkNa3ds3f7jOp3dyloOZtwMtCBQk=";
 
-  nativeBuildInputs = [ ast-grep ];
-
-  postPatch =
-    # Remove the test case that is not compatible with nix-build
-    ''
-      ast-grep run \
-        --pattern 'func TestLipo_ArchsToLocalFiles($$$) { $$$ }' \
-        --rewrite "" \
-        pkg/lipo/archs_test.go
-    '';
   buildPhase = ''
     runHook preBuild
 
-    make build VERSION=${version} REVISION="" BINARY=$out/bin/lipo
+    make build VERSION=${finalAttrs.version} REVISION="" BINARY=$out/bin/lipo
 
     runHook postBuild
   '';
@@ -44,16 +33,14 @@ buildGoModule rec {
   versionCheckProgramArg = "-version";
   doInstallCheck = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Designed to be compatible with macOS lipo, written in golang";
     homepage = "https://github.com/konoui/lipo";
-    changelog = "https://github.com/konoui/lipo/releases/tag/v${version}";
+    changelog = "https://github.com/konoui/lipo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     mainProgram = "lipo";
   };
-}
+})
