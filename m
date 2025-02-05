From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rescript-language-server: init at 1.62.0
Date: Wed, 05 Feb 2025 21:48:16 +0000
Message-ID: <379703.patch.ef92c406941a@nixpkgs.nixlore.dev>
In-Reply-To: <379703@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703/commits/ef92c406941ad6cf93ac35a0903c4c978c948934
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chenglou92.rescript-vscode/default.nix    |  4 ++
 .../re/rescript-language-server/package.nix   | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/re/rescript-language-server/package.nix

diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
index c77c1ea30f2a..3ac8aa007334 100644
--- a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
@@ -23,6 +23,10 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
     inherit version;
     hash = "sha256-yUAhysTM9FXo9ZAzrto+tnjnofIUEQAGBg3tjIainrY=";
   };
+
+  # For rescript-language-server
+  passthru.rescript-editor-analysis = rescript-editor-analysis;
+
   postPatch = ''
     rm -r ${analysisDir}
     ln -s ${rescript-editor-analysis}/bin ${analysisDir}
diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
new file mode 100644
index 000000000000..ab398cee3c10
--- /dev/null
+++ b/pkgs/by-name/re/rescript-language-server/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  esbuild,
+  nix-update-script,
+  versionCheckHook,
+  rescript-editor-analysis,
+}:
+let
+  version = "1.62.0";
+
+  platformDir =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "darwin"
+    else
+      throw "Unsupported system: ${stdenv.system}";
+in
+buildNpmPackage rec {
+  pname = "rescript-language-server";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "rescript-lang";
+    repo = "rescript-vscode";
+    tag = version;
+    hash = "sha256-Tox5Qq0Kpqikac90sQww2cGr9RHlXnVy7GMnRA18CoA=";
+  };
+
+  sourceRoot = "${src.name}/server";
+  npmDepsHash = "sha256-Qi41qDJ0WR0QWw7guhuz1imT51SqI7mORGjNbmZWnio=";
+
+  strictDeps = true;
+  nativeBuildInputs = [ esbuild ];
+
+  # Tries to do funny things (install all packages for the entire repo) if you don't override it. This is just a copy paste
+  # from the package.json.
+  buildPhase = ''
+    runHook preBuild
+
+    # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/.github/workflows/ci.yml#L182-L183
+    mkdir analysis_binaries/${platformDir}
+    cp ${rescript-editor-analysis}/bin/* analysis_binaries/${platformDir}/
+
+    # https://github.com/rescript-lang/rescript-vscode/blob/1.62.0/package.json#L252
+    esbuild src/cli.ts --bundle --sourcemap --outfile=out/cli.js --format=cjs --platform=node --loader:.node=file --minify
+
+    runHook postBuild
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ReScript Language Server";
+    homepage = "https://github.com/rescript-lang/rescript-vscode/tree/${version}/server";
+    changelog = "https://github.com/rescript-lang/rescript-vscode/releases/tag/${version}";
+    mainProgram = "rescript-language-server";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [ lib.maintainers.RossSmyth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 136839c9fc49..cf50f2cfdd02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8173,6 +8173,11 @@ with pkgs;
   inherit (callPackage ../development/tools/replay-io { })
     replay-io replay-node-cli;
 
+  rescript-language-server = let
+    version = "1.62.0";
+    rescript-editor-analysis = callPackage ../applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix { inherit version; };
+  in callPackage ../by-name/re/rescript-language-server/package.nix { inherit rescript-editor-analysis; };
+
   rnginline = with python3Packages; toPythonApplication rnginline;
 
   rr = callPackage ../development/tools/analysis/rr { };
