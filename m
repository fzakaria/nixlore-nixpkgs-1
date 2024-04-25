From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm: add top-level attribute
Date: Thu, 25 Apr 2024 15:03:28 +0000
Message-ID: <306796.patch.5875d5c05319@nixpkgs.nixlore.dev>
In-Reply-To: <306796@nixpkgs.nixlore.dev>
References: <306796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306796/commits/5875d5c053199ec30f8e095dd7c4dabcf6198783
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npm/package.nix               | 48 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 -------
 4 files changed, 49 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/np/npm/package.nix

diff --git a/pkgs/by-name/np/npm/package.nix b/pkgs/by-name/np/npm/package.nix
new file mode 100644
index 000000000000..cdee99d8b589
--- /dev/null
+++ b/pkgs/by-name/np/npm/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, nodejs-slim
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "npm";
+  version = "9.8.1";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/npm/-/npm-${finalAttrs.version}.tgz";
+    hash = "sha256-Dz4q6VaSkSdBFLdl2NebZE9j+hYkl9ruVERtmmAOD3k=";
+  };
+
+  dontUnpack = true;
+
+  # We only want to patch shebangs in /bin, and not the whole node_modules
+  dontPatchShebangs = true;
+
+  buildInputs = [ nodejs-slim ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/node_modules/npm/ $out/share/{man/,bash-completion/completions/,fish/vendor_completions.d/}
+    tar xf $src --strip-components=1 -C $out/lib/node_modules/npm/
+    rm $out/lib/node_modules/npm/bin/{npm,npx}
+    patchShebangs --host $out/lib/node_modules/npm/bin/
+    ln -s $out/lib/node_modules/npm/bin/npm-cli.js $out/bin/npm
+    ln -s $out/lib/node_modules/npm/bin/npx-cli.js $out/bin/npx
+    mv $out/lib/node_modules/npm/man/ $out/share/
+    mv $out/lib/node_modules/npm/lib/utils/completion.sh $out/share/bash-completion/completions/npm.bash
+    mv $out/lib/node_modules/npm/lib/utils/completion.fish $out/share/fish/vendor_completions.d/npm.fish
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/npm/cli/releases/tag/v${finalAttrs.version}";
+    description = "A package manager for JavaScript";
+    homepage = "https://docs.npmjs.com/cli";
+    license = lib.licenses.artistic2;
+    mainProgram = "npm";
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 64708d8ffd92..069d0ef94a13 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -110,6 +110,7 @@ mapAliases {
   musescore-downloader = pkgs.dl-librescore; # added 2023-08-19
   inherit (pkgs) near-cli; # added 2023-09-09
   node-inspector = throw "node-inspector was removed because it was broken"; # added 2023-08-21
+  npm = pkgs.npm; # Added 2023-07-28
   inherit (pkgs) npm-check-updates; # added 2023-08-22
   ocaml-language-server = throw "ocaml-language-server was removed because it was abandoned upstream"; # added 2023-09-04
   parcel-bundler = parcel; # added 2023-09-04
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index c0d021e9f472..d21ce2cc1c7b 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -175,7 +175,6 @@
 , "node2nix"
 , "nodemon"
 , "np"
-, "npm"
 , "npm-merge-driver"
 , "nrm"
 , "orval"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 9b498be3b7fa..b21cb4520bb8 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -87257,24 +87257,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  npm = nodeEnv.buildNodePackage {
-    name = "npm";
-    packageName = "npm";
-    version = "10.5.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/npm/-/npm-10.5.0.tgz";
-      sha512 = "Ejxwvfh9YnWVU2yA5FzoYLTW52vxHCz+MHrOFg9Cc8IFgF/6f5AGPAvb5WTay5DIUP1NIfN3VBZ0cLlGO0Ys+A==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "a package manager for JavaScript";
-      homepage = "https://docs.npmjs.com/";
-      license = "Artistic-2.0";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   npm-merge-driver = nodeEnv.buildNodePackage {
     name = "npm-merge-driver";
     packageName = "npm-merge-driver";
