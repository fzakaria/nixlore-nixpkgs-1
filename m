From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartz: init at 4.4.0
Date: Tue, 11 Feb 2025 15:05:40 +0000
Message-ID: <381186.patch.fa7b30065826@nixpkgs.nixlore.dev>
In-Reply-To: <381186@nixpkgs.nixlore.dev>
References: <381186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381186/commits/fa7b3006582662bfe88a04a38fab8807d1038301
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dont-read-version-from-package-json.patch | 23 ++++++++++
 pkgs/by-name/qu/quartz/package.nix            | 43 +++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/qu/quartz/dont-read-version-from-package-json.patch
 create mode 100644 pkgs/by-name/qu/quartz/package.nix

diff --git a/pkgs/by-name/qu/quartz/dont-read-version-from-package-json.patch b/pkgs/by-name/qu/quartz/dont-read-version-from-package-json.patch
new file mode 100644
index 000000000000..2209872e5016
--- /dev/null
+++ b/pkgs/by-name/qu/quartz/dont-read-version-from-package-json.patch
@@ -0,0 +1,23 @@
+diff --git a/quartz/cli/constants.js b/quartz/cli/constants.js
+index f4a9ce5..e0f0252 100644
+--- a/quartz/cli/constants.js
++++ b/quartz/cli/constants.js
+@@ -11,5 +11,5 @@ export const cwd = process.cwd()
+ export const cacheDir = path.join(cwd, ".quartz-cache")
+ export const cacheFile = "./quartz/.quartz-cache/transpiled-build.mjs"
+ export const fp = "./quartz/build.ts"
+-export const { version } = JSON.parse(readFileSync("./package.json").toString())
++export const version = "4.4.0"
+ export const contentCacheFolder = path.join(cacheDir, "content-cache")
+diff --git a/quartz/components/Footer.tsx b/quartz/components/Footer.tsx
+index cff28cb..30f72f0 100644
+--- a/quartz/components/Footer.tsx
++++ b/quartz/components/Footer.tsx
+@@ -1,6 +1,6 @@
+ import { QuartzComponent, QuartzComponentConstructor, QuartzComponentProps } from "./types"
+ import style from "./styles/footer.scss"
+-import { version } from "../../package.json"
++import { version } from "../cli/constants.js
+ import { i18n } from "../i18n"
+ 
+ interface Options {
diff --git a/pkgs/by-name/qu/quartz/package.nix b/pkgs/by-name/qu/quartz/package.nix
new file mode 100644
index 000000000000..805de18d25e8
--- /dev/null
+++ b/pkgs/by-name/qu/quartz/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  nodejs,
+}:
+
+buildNpmPackage rec {
+  pname = "quartz";
+  version = "4.4.0";
+
+  src = fetchFromGitHub {
+    owner = "jackyzha0";
+    repo = "quartz";
+    rev = "v${version}";
+    hash = "sha256-ImL9QycKNWnI7hFej6HeJra2flsdnrC+hoRrfW9kw2Q=";
+  };
+
+  # Hardcode the version instead of reading it from
+  # package.json, that we don't want to carry around
+  patches = [ ./dont-read-version-from-package-json.patch ];
+
+  dontNpmBuild = true;
+
+  # The deprecation notices breaks the CLI
+  postFixup = ''
+    makeWrapper ${nodejs}/bin/node $out/bin/quartz \
+      --add-flags --no-deprecation \
+      --add-flags $out/lib/node_modules/@jackyzha0/quartz/quartz/bootstrap-cli.mjs \
+  '';
+
+  npmDepsHash = "sha256-TAbNdOoYxLEzPxIOvECqu6IROW3PUW612K0cUm6/4aM=";
+
+  meta = with lib; {
+    description = "A fast static-site generator for Markdown content";
+    mainProgram = "quartz";
+    homepage = "https://github.com/jackyzha0/quartz/";
+    changelog = "https://github.com/jackyzha0/quartz/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ julienmalka ];
+  };
+
+}
