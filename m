From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rp2040js: init at 1.1.1
Date: Tue, 03 Jun 2025 22:00:30 +0000
Message-ID: <413734.patch.c6601b36d38f@nixpkgs.nixlore.dev>
In-Reply-To: <413734@nixpkgs.nixlore.dev>
References: <413734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413734/commits/c6601b36d38fbc995b72032a64164d388862061e
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rp2040js/package.nix          | 71 +++++++++++++++++++
 pkgs/by-name/rp/rp2040js/tsc-build-demo.patch | 43 +++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/rp/rp2040js/package.nix
 create mode 100644 pkgs/by-name/rp/rp2040js/tsc-build-demo.patch

diff --git a/pkgs/by-name/rp/rp2040js/package.nix b/pkgs/by-name/rp/rp2040js/package.nix
new file mode 100644
index 000000000000..c5b97b15fd5b
--- /dev/null
+++ b/pkgs/by-name/rp/rp2040js/package.nix
@@ -0,0 +1,71 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  testers,
+
+  buildNpmPackage,
+  typescript,
+  nodejs,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "rp2040js";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "wokwi";
+    repo = "rp2040js";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yra47Rg4xMmRX598LX4SvVhuS/ox5gS+j2mBk7E2nIY=";
+  };
+
+  nativeBuildInputs = [
+    typescript
+    makeWrapper
+  ];
+
+  patches = [ ./tsc-build-demo.patch ];
+
+  buildPhase = ''
+    tsc
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    mkdir -p $out/lib/rp2040js
+
+    cp -R ./dist/. $out/lib/rp2040js/
+    cp -R ./node_modules/ $out/lib/rp2040js/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/rp2040js \
+      --add-flags "$out/lib/rp2040js/demo/emulator-run.js" \
+      --prefix NODE_PATH : "$out/lib/rp2040js/"
+  '';
+
+  dontFixup = true;
+
+  npmDepsHash = "sha256-sNMv/zoNwA+pIpDMNzCXcnLWEuBLgQrkdSeQjCELbqY=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      inherit (finalAttrs) version;
+    };
+  };
+
+  meta = {
+    description = "Raspberry Pi Pico (RP2040) Emulator";
+    homepage = "https://github.com/wokwi/rp2040js";
+    changelog = "https://github.com/wokwi/rp2040js/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.baileylu
+    ];
+    mainProgram = "rp2040js";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+    ];
+  };
+})
diff --git a/pkgs/by-name/rp/rp2040js/tsc-build-demo.patch b/pkgs/by-name/rp/rp2040js/tsc-build-demo.patch
new file mode 100644
index 000000000000..cf1008615e7f
--- /dev/null
+++ b/pkgs/by-name/rp/rp2040js/tsc-build-demo.patch
@@ -0,0 +1,43 @@
+From 4921fbf7168e82a1405a61008412f01721957879 Mon Sep 17 00:00:00 2001
+From: Luke Bailey <baileylu@tcd.ie>
+Date: Tue, 3 Jun 2025 22:20:12 +0100
+Subject: [PATCH] Include demo folder in build for command line package target
+
+---
+ tsconfig.json | 14 ++++++++++----
+ 1 file changed, 10 insertions(+), 4 deletions(-)
+
+diff --git a/tsconfig.json b/tsconfig.json
+index 494c2b4..59018de 100644
+--- a/tsconfig.json
++++ b/tsconfig.json
+@@ -1,9 +1,9 @@
+ {
+   "compilerOptions": {
+-    "rootDir": "src",
++    "rootDir": ".",
+     "target": "es2018",
+     "module": "NodeNext",
+-    "outDir": "./dist/esm" /* Redirect output structure to the directory. */,
++    "outDir": "./dist" /* Redirect output structure to the directory. */,
+     "strict": true /* Enable all strict type-checking options. */,
+     "noFallthroughCasesInSwitch": true /* Report errors for fallthrough cases in switch statement. */,
+     "declaration": true,
+@@ -12,6 +12,12 @@
+     "forceConsistentCasingInFileNames": true /* Disallow inconsistently-cased references to the same file. */,
+     "useDefineForClassFields": false
+   },
+-  "include": ["src/**/*.ts"],
+-  "exclude": ["src/**/*.spec.ts"]
++  "include": [
++    "src/**/*.ts",
++    "demo/**/*.ts"
++  ],
++  "exclude": [
++    "src/**/*.spec.ts",
++    "demo/**/*.spec.ts"
++  ]
+ }
+-- 
+2.49.0
+
