From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shoko-webui: init at 2.2.0
Date: Sun, 20 Oct 2024 17:19:14 +0000
Message-ID: <350065.patch.97afd42f06cf@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065/commits/97afd42f06cf8e00661c245e808257c74f6c6e79
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shoko-webui/no-commit-hash.patch       | 20 ++++++
 pkgs/by-name/sh/shoko-webui/package.nix       | 64 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
 create mode 100644 pkgs/by-name/sh/shoko-webui/package.nix

diff --git a/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch b/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
new file mode 100644
index 000000000000..62fb78419061
--- /dev/null
+++ b/pkgs/by-name/sh/shoko-webui/no-commit-hash.patch
@@ -0,0 +1,20 @@
+diff --git a/vite.config.mjs b/vite.config.mjs
+index 481b319..186ba94 100644
+--- a/vite.config.mjs
++++ b/vite.config.mjs
+@@ -1,6 +1,5 @@
+ import path from 'path';
+ import { writeFile } from 'fs/promises';
+-import childProcess from 'child_process';
+ import pkg from './package.json';
+ 
+ import { defineConfig } from 'vite';
+@@ -54,7 +53,7 @@ export default defineConfig(async () => {
+ });
+ 
+ async function setupEnv(isDebug) {
+-  const gitHash = childProcess.execSync("git log --pretty=format:'%h' -n 1").toString().replace(/["']/g, '');
++  const gitHash = '';
+   const appVersion = pkg.version;
+ 
+   process.env.VITE_GITHASH = gitHash;
diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
new file mode 100644
index 000000000000..26e0af127caa
--- /dev/null
+++ b/pkgs/by-name/sh/shoko-webui/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  lib,
+  shoko,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "shoko-webui";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ShokoAnime";
+    repo = "Shoko-WebUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-plXTAN3V0tcAe+uMs4XwYHO1UC9DCAxcMPVNKdFobcY=";
+  };
+
+  # Avoid requiring git as a build time dependency. It's used for version
+  # checking in the updater, which shouldn't be used if the webui is managed
+  # declaratively anyway.
+  patches = [ ./no-commit-hash.patch ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-4/Qbg+jUagPUiQPoc57drorbEkn1ShsPZynvct+HX7A=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  passthru.updateSript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/ShokoAnime/Shoko-WebUI";
+    changelog = "https://github.com/ShokoAnime/Shoko-WebUI/releases/tag/v${finalAttrs.version}";
+    description = "Web-based frontend for the Shoko anime management system";
+    maintainers = with lib.maintainers; [
+      diniamo
+      nanoyaki
+    ];
+    inherit (shoko.meta) license platforms;
+  };
+})
