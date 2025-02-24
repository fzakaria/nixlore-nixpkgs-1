From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip: some progress on 3.0.20
Date: Mon, 24 Feb 2025 13:57:28 +0000
Message-ID: <384774.patch.3999a453bdd1@nixpkgs.nixlore.dev>
In-Reply-To: <384774@nixpkgs.nixlore.dev>
References: <384774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384774/commits/3999a453bdd1ad68a357bd4fd6f1e56d6e348204
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elm-pages/fix-read-only.patch | 59 -------------------
 .../by-name/el/elm-pages/init-read-only.patch | 39 ++++++++++++
 pkgs/by-name/el/elm-pages/package.nix         | 38 ++++++++++--
 pkgs/by-name/el/elm-pages/read-only.patch     | 39 ++++++++++++
 4 files changed, 111 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/el/elm-pages/fix-read-only.patch
 create mode 100644 pkgs/by-name/el/elm-pages/init-read-only.patch
 create mode 100644 pkgs/by-name/el/elm-pages/read-only.patch

diff --git a/pkgs/by-name/el/elm-pages/fix-read-only.patch b/pkgs/by-name/el/elm-pages/fix-read-only.patch
deleted file mode 100644
index 12ac6563f166..000000000000
--- a/pkgs/by-name/el/elm-pages/fix-read-only.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/generator/src/codegen.js b/generator/src/codegen.js
-index a0ef8806e..fe00ac904 100644
---- a/generator/src/codegen.js
-+++ b/generator/src/codegen.js
-@@ -20,33 +20,33 @@ async function generate(basePath) {
-
-   const uiFileContent = elmPagesUiFile();
-   await Promise.all([
--    fs.promises.copyFile(
--      path.join(__dirname, `./Page.elm`),
--      `./.elm-pages/Page.elm`
-+    fs.promises.writeFile(
-+      `./.elm-pages/Page.elm`,
-+      fs.readFileSync(path.join(__dirname, `./Page.elm`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./elm-application.json`),
--      `./elm-stuff/elm-pages/elm-application.json`
-+    fs.promises.writeFile(
-+      `./elm-stuff/elm-pages/elm-application.json`,
-+      fs.readFileSync(path.join(__dirname, `./elm-application.json`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./Page.elm`),
--      `./elm-stuff/elm-pages/.elm-pages/Page.elm`
-+    fs.promises.writeFile(
-+      `./elm-stuff/elm-pages/.elm-pages/Page.elm`,
-+      fs.readFileSync(path.join(__dirname, `./Page.elm`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./SharedTemplate.elm`),
--      `./.elm-pages/SharedTemplate.elm`
-+    fs.promises.writeFile(
-+      `./.elm-pages/SharedTemplate.elm`,
-+      fs.readFileSync(path.join(__dirname, `./SharedTemplate.elm`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./SharedTemplate.elm`),
--      `./elm-stuff/elm-pages/.elm-pages/SharedTemplate.elm`
-+    fs.promises.writeFile(
-+      `./elm-stuff/elm-pages/.elm-pages/SharedTemplate.elm`,
-+      fs.readFileSync(path.join(__dirname, `./SharedTemplate.elm`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./SiteConfig.elm`),
--      `./.elm-pages/SiteConfig.elm`
-+    fs.promises.writeFile(
-+      `./.elm-pages/SiteConfig.elm`,
-+      fs.readFileSync(path.join(__dirname, `./SiteConfig.elm`))
-     ),
--    fs.promises.copyFile(
--      path.join(__dirname, `./SiteConfig.elm`),
--      `./elm-stuff/elm-pages/.elm-pages/SiteConfig.elm`
-+    fs.promises.writeFile(
-+      `./elm-stuff/elm-pages/.elm-pages/SiteConfig.elm`,
-+      fs.readFileSync(path.join(__dirname, `./SiteConfig.elm`))
-     ),
-     fs.promises.writeFile("./.elm-pages/Pages.elm", uiFileContent),
-     // write `Pages.elm` with cli interface
diff --git a/pkgs/by-name/el/elm-pages/init-read-only.patch b/pkgs/by-name/el/elm-pages/init-read-only.patch
new file mode 100644
index 000000000000..871ebd1a15ea
--- /dev/null
+++ b/pkgs/by-name/el/elm-pages/init-read-only.patch
@@ -0,0 +1,39 @@
+diff --git a/generator/src/init.js b/generator/src/init.js
+index 06386ff..7127dae 100644
+--- a/generator/src/init.js
++++ b/generator/src/init.js
+@@ -6,6 +6,20 @@ import { fileURLToPath } from "url";
+ const __filename = fileURLToPath(import.meta.url);
+ const __dirname = path.dirname(__filename);
+
++let walknDo = function(somePath, doStuff) {
++  doStuff(somePath, true);
++  const dir = fs.readdirSync(somePath)
++  dir.forEach((i) => {
++    let p = path.join(somePath, i);
++    const s = fs.statSync(p)
++    if (s.isDirectory()) {
++      walknDo(p, doStuff)
++    } else {
++      doStuff(p);
++    }
++  });
++}
++
+ /**
+  * @param {string} name
+  */
+@@ -18,6 +32,13 @@ export async function run(name) {
+   if (!fs.existsSync(name)) {
+     try {
+       await fsExtra.copy(template, appRoot);
++      walknDo(appRoot, (file, isDir) => {
++        if (isDir) {
++          fs.chmodSync(file, 0o755);
++        } else {
++          fs.chmodSync(file, 0o644);
++        }
++      });
+       fs.renameSync(
+         path.resolve(appRoot, "gitignore"),
+         path.resolve(appRoot, ".gitignore")
\ No newline at end of file
diff --git a/pkgs/by-name/el/elm-pages/package.nix b/pkgs/by-name/el/elm-pages/package.nix
index a1095ca4689b..a8a6a7241ac1 100644
--- a/pkgs/by-name/el/elm-pages/package.nix
+++ b/pkgs/by-name/el/elm-pages/package.nix
@@ -5,6 +5,9 @@
   elmPackages,
   writeScriptBin,
   stdenv,
+  esbuild,
+  buildGoModule,
+  nodejs_20,
 }:
 let
   # Patching binwrap by NoOp script
@@ -17,24 +20,49 @@ let
     #! ${stdenv.shell}
     echo "binwrap-install called: Doing nothing"
   '';
+
+  ESBUILD_BINARY_PATH = lib.getExe (
+    esbuild.override {
+      buildGoModule =
+        args:
+        buildGoModule (
+          args
+          // rec {
+            version = "0.21.5";
+            src = fetchFromGitHub {
+              owner = "evanw";
+              repo = "esbuild";
+              rev = "v${version}";
+              hash = "sha256-FpvXWIlt67G8w3pBKZo/mcp57LunxDmRUaCU/Ne89B8=";
+            };
+            vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+          }
+        );
+    }
+  );
 in
 buildNpmPackage rec {
   pname = "elm-pages";
-  version = "2.1.11";
+  version = "3.0.20";
+  nodejs = nodejs_20;
 
   src = fetchFromGitHub {
     owner = "dillonkearns";
     repo = "elm-pages";
     rev = "v${version}";
-    hash = "sha256-HlxllQJ6vBUiIofKLVFz1gLrKXNW8qcPKqPnCMvaDEY=";
+    hash = "sha256-Z319PuVnMCmDB7ew6wbFHYFGBLmBVNpE79phLXjIObs=";
   };
 
-  npmDepsHash = "sha256-eWqea0sU4QMP7U32wmJSwkq7NdMGV7v0r8WSK6CawS0=";
-
-  patches = [ ./fix-read-only.patch ];
+  npmDepsHash = "sha256-KQEkPtNxrsr2NAOeg79rkvP5Js5Gfox+Y/GqtRhBepE=";
 
   dontNpmBuild = true;
 
+  postPatchPhase = ''
+    sed -i 's/"esbuild": "0\.19\.12"/"esbuild": "0.21.5"/' package.json
+  '';
+
+  patches = [ ./read-only.patch ./init-read-only.patch ];
+
   nativeBuildInputs = [
     binwrap
     binwrap-install
diff --git a/pkgs/by-name/el/elm-pages/read-only.patch b/pkgs/by-name/el/elm-pages/read-only.patch
new file mode 100644
index 000000000000..e98f337ef76f
--- /dev/null
+++ b/pkgs/by-name/el/elm-pages/read-only.patch
@@ -0,0 +1,39 @@
+diff --git a/generator/src/codegen.js b/generator/src/codegen.js
+index baf5368..e5edf4d 100644
+--- a/generator/src/codegen.js
++++ b/generator/src/codegen.js
+@@ -37,9 +37,9 @@ export async function generate(basePath) {
+     copyToBoth("SiteConfig.elm"),
+
+     fs.promises.writeFile("./.elm-pages/Pages.elm", uiFileContent),
+-    fs.promises.copyFile(
+-      path.join(__dirname, `./elm-application.json`),
+-      `./elm-stuff/elm-pages/elm-application.json`
++    fs.promises.writeFile(
++      `./elm-stuff/elm-pages/elm-application.json`,
++      fs.readFileSync(path.join(__dirname, `./elm-application.json`))
+     ),
+     // write `Pages.elm` with cli interface
+     fs.promises.writeFile(
+@@ -82,9 +82,9 @@ function writeFetcherModules(basePath, fetcherData) {
+ }
+
+ async function newCopyBoth(modulePath) {
+-  await fs.promises.copyFile(
+-    path.join(__dirname, modulePath),
+-    path.join(`./elm-stuff/elm-pages/client/.elm-pages/`, modulePath)
++  await fs.promises.writeFile(
++    path.join(`./elm-stuff/elm-pages/client/.elm-pages/`, modulePath),
++    fs.readFileSync(path.join(__dirname, modulePath))
+   );
+ }
+
+@@ -197,7 +197,7 @@ async function copyFileEnsureDir(from, to) {
+   await fs.promises.mkdir(path.dirname(to), {
+     recursive: true,
+   });
+-  await fs.promises.copyFile(from, to);
++  await fs.promises.writeFile(to, fs.readFileSync(from));
+ }
+
+ /**
\ No newline at end of file
