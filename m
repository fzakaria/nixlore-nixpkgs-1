From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maputnik: init at 2.1.1
Date: Fri, 06 Sep 2024 18:29:56 +0000
Message-ID: <340160.patch.0ca6d9a6f4bb@nixpkgs.nixlore.dev>
In-Reply-To: <340160@nixpkgs.nixlore.dev>
References: <340160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340160/commits/0ca6d9a6f4bbea2edabfe4a319ffee2cc1e41aee
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maputnik/no-cypress.patch | 64 +++++++++++++++++++++++
 pkgs/by-name/ma/maputnik/package.nix      | 60 +++++++++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/ma/maputnik/no-cypress.patch
 create mode 100644 pkgs/by-name/ma/maputnik/package.nix

diff --git a/pkgs/by-name/ma/maputnik/no-cypress.patch b/pkgs/by-name/ma/maputnik/no-cypress.patch
new file mode 100644
index 000000000000..f1ef71c51ac2
--- /dev/null
+++ b/pkgs/by-name/ma/maputnik/no-cypress.patch
@@ -0,0 +1,64 @@
+diff --git a/package.json b/package.json
+index c12e765..4cc2f53 100644
+--- a/package.json
++++ b/package.json
+@@ -36,7 +36,6 @@
+     "classnames": "^2.5.1",
+     "codemirror": "^5.65.2",
+     "color": "^4.2.3",
+-    "cypress-plugin-tab": "^1.0.5",
+     "detect-browser": "^5.3.0",
+     "events": "^3.3.0",
+     "file-saver": "^2.0.5",
+@@ -96,10 +95,8 @@
+     }
+   },
+   "devDependencies": {
+-    "@cypress/code-coverage": "^3.12.30",
+     "@istanbuljs/nyc-config-typescript": "^1.0.2",
+     "@rollup/plugin-replace": "^5.0.5",
+-    "@shellygo/cypress-test-utils": "^2.1.9",
+     "@types/codemirror": "^5.60.15",
+     "@types/color": "^3.0.6",
+     "@types/cors": "^2.8.17",
+@@ -127,7 +124,6 @@
+     "@types/uuid": "^9.0.8",
+     "@vitejs/plugin-react": "^4.2.1",
+     "cors": "^2.8.5",
+-    "cypress": "^13.13.0",
+     "eslint": "^8.57.0",
+     "eslint-plugin-react": "^7.34.1",
+     "eslint-plugin-react-hooks": "^4.6.0",
+diff --git a/tsconfig.json b/tsconfig.json
+index 24f3388..8b2ed4f 100644
+--- a/tsconfig.json
++++ b/tsconfig.json
+@@ -21,7 +21,7 @@
+       "noUnusedParameters": true,
+       "noFallthroughCasesInSwitch": true
+     },
+-    "include": ["src", "cypress/e2e"],
++    "include": ["src"],
+     "references": [{ "path": "./tsconfig.node.json" }],
+     // TODO: Remove when issue is resolved https://github.com/cypress-io/cypress/issues/27448
+     "ts-node": {
+@@ -30,4 +30,4 @@
+         "moduleResolution": "Node"
+       }
+     }
+-}
+\ No newline at end of file
++}
+diff --git a/vite.config.ts b/vite.config.ts
+index e1ca3e8..7fd6380 100644
+--- a/vite.config.ts
++++ b/vite.config.ts
+@@ -21,7 +21,7 @@ export default defineConfig({
+     }) as any,
+     react(),
+     istanbul({
+-      cypress: true,
++      cypress: false,
+       requireEnv: false,
+       nycrcPath: "./.nycrc.json",
+       forceBuildInstrument: true, //Instrument the source code for cypress runs
diff --git a/pkgs/by-name/ma/maputnik/package.nix b/pkgs/by-name/ma/maputnik/package.nix
new file mode 100644
index 000000000000..33ba2fe05303
--- /dev/null
+++ b/pkgs/by-name/ma/maputnik/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkgs,
+}:
+
+buildGoModule rec {
+  pname = "maputnik";
+  version = "2.1.1";
+  maputnikSrc = fetchFromGitHub {
+    owner = "maplibre";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-rrrRX+W1OQ16ss11x1qFWBxoQBOiOUlL5lQfGUMkVU0=";
+  };
+  src = "${maputnikSrc}/desktop";
+  vendorHash = "sha256-UPYpYEY2fdez5o2uYdjWAfA8A4DyA88K7sIPEUFQzyw=";
+
+  maputnikNpm = buildNpmPackage rec {
+    inherit pname version;
+    src = maputnikSrc;
+
+    npmDepsHash = "sha256-I4rgk3RKCtEQvzwlzCrBdim9xlilciIuOqxhqlNyaFc=";
+    npmFlags = [ "--legacy-peer-deps" ];
+    dontNpmBuild = true;
+    makeCacheWritable = true;
+
+    patches = [ ./no-cypress.patch ];
+
+    buildPhase = "./node_modules/vite/bin/vite.js build --base=/ --outDir=editor";
+    installPhase = "mkdir -p $out/lib && cp -r editor $out/lib/";
+  };
+
+  nativeBuildInputs = [ pkgs.go-rice ];
+
+  # TODO: DesktopVersion removed in master
+  versionGo = pkgs.writeText "version.go" ''
+    package main
+
+    const DesktopVersion = "1.1.1"
+    const EditorVersion = "${version}"
+  '';
+
+  preConfigure = ''
+    cp ${versionGo} version.go
+    cp -r ${maputnikNpm}/lib/editor .
+    rice embed-go
+  '';
+
+  postInstall = "mv $out/bin/desktop $out/bin/maputnik";
+
+  meta = {
+    description = "An open source visual editor for the 'MapLibre Style Specification'";
+    homepage = "https://github.com/maplibre/maputnik/wiki";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ starsep ];
+  };
+}
