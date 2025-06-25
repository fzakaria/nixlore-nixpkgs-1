From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rescript-language-server: Clean-up with finalAttrs, more platforms, symlink binary
Date: Wed, 25 Jun 2025 20:43:01 +0000
Message-ID: <420030.patch.b814e94cacf0@nixpkgs.nixlore.dev>
In-Reply-To: <420030@nixpkgs.nixlore.dev>
References: <420030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420030/commits/b814e94cacf063d3e30093656bcd90311630a383
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. rec -> finalAttrs
2. Add platforms (they are marked as broken though)
3. symlink the analysis binary into the directory so that it's not copied
---
 .../re/rescript-language-server/package.nix   | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
index ea7a87e5f530..8e65671dd9e7 100644
--- a/pkgs/by-name/re/rescript-language-server/package.nix
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -9,23 +9,25 @@
   rescript-editor-analysis,
 }:
 let
-  version = "1.62.0";
-
   platformDir =
     if stdenv.hostPlatform.isLinux then
       "linux"
     else if stdenv.hostPlatform.isDarwin then
       "darwin"
+    else if stdenv.hostPlatform.isFreeBSD then
+      "freebsd"
+    else if stdenv.hostPlatform.isWindows then
+      "win32"
     else
       throw "Unsupported system: ${stdenv.system}";
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   # These have the same source, and must be the same version.
-  inherit (rescript-editor-analysis) src;
+  inherit (rescript-editor-analysis) src version;
   pname = "rescript-language-server";
-  inherit version;
 
-  sourceRoot = "${src.name}/server";
+  sourceRoot = "${finalAttrs.src.name}/server";
+
   npmDepsHash = "sha256-Qi41qDJ0WR0QWw7guhuz1imT51SqI7mORGjNbmZWnio";
 
   strictDeps = true;
@@ -36,31 +38,40 @@ buildNpmPackage rec {
   buildPhase = ''
     runHook preBuild
 
-    # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/.github/workflows/ci.yml#L182-L183
-    mkdir analysis_binaries/${platformDir}
-    cp ${lib.getExe rescript-editor-analysis} analysis_binaries/${platformDir}/
-
     # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/package.json#L252
     esbuild src/cli.ts --bundle --sourcemap --outfile=out/cli.js --format=cjs --platform=node --loader:.node=file --minify
 
     runHook postBuild
   '';
 
+  postInstall = ''
+    DIR="$out/lib/node_modules/@rescript/language-server/analysis_binaries/${platformDir}"
+
+    mkdir -p "$DIR"
+    ln -s ${lib.getExe rescript-editor-analysis} "$DIR"/rescript-editor-analysis
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex" "([0-9]\.[0-9][0-9]\.[0-9])"]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "([0-9]+\.[0-9]+\.[0-9]+)"
+    ];
+  };
 
   meta = {
     description = "ReScript Language Server";
-    homepage = "https://github.com/rescript-lang/rescript-vscode/tree/${version}/server";
-    changelog = "https://github.com/rescript-lang/rescript-vscode/releases/tag/${version}";
+    homepage = "https://github.com/rescript-lang/rescript-vscode/tree/${finalAttrs.version}/server";
+    changelog = "https://github.com/rescript-lang/rescript-vscode/releases/tag/${finalAttrs.version}";
     mainProgram = "rescript-language-server";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.RossSmyth ];
+    # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/CONTRIBUTING.md?plain=1#L186
+    platforms = with lib.platforms; linux ++ darwin ++ windows ++ freebsd;
+    maintainers = with lib.maintainers; [ RossSmyth ];
   };
-}
+})
