From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettierd: move to by-name; nixfmt-rfc-style
Date: Sat, 06 Jul 2024 16:52:45 +0000
Message-ID: <325075.patch.b7442e877062@nixpkgs.nixlore.dev>
In-Reply-To: <325075@nixpkgs.nixlore.dev>
References: <325075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325075/commits/b7442e877062473e5a7e6ed3076b2df28763c7c2
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettierd/package.json        | 45 +++++++++++++++
 pkgs/by-name/pr/prettierd/package.nix         | 55 +++++++++++++++++++
 pkgs/development/tools/prettierd/default.nix  | 52 ------------------
 pkgs/development/tools/prettierd/package.json | 45 ---------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 100 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/pr/prettierd/package.json
 create mode 100644 pkgs/by-name/pr/prettierd/package.nix
 delete mode 100644 pkgs/development/tools/prettierd/default.nix
 delete mode 100644 pkgs/development/tools/prettierd/package.json

diff --git a/pkgs/by-name/pr/prettierd/package.json b/pkgs/by-name/pr/prettierd/package.json
new file mode 100644
index 000000000000..085e4ab73f7c
--- /dev/null
+++ b/pkgs/by-name/pr/prettierd/package.json
@@ -0,0 +1,45 @@
+{
+  "name": "@fsouza/prettierd",
+  "version": "0.25.3",
+  "description": "prettier, as a daemon",
+  "bin": {
+    "prettierd": "./bin/prettierd"
+  },
+  "scripts": {
+    "prepare": "yarn build",
+    "build": "tsc -b",
+    "run": "node bin/prettierd",
+    "start": "node bin/prettierd start",
+    "prettier:check": "prettier --check .",
+    "prettier:fix": "prettier --write ."
+  },
+  "repository": {
+    "type": "git",
+    "url": "git+https://github.com/fsouza/prettierd.git"
+  },
+  "author": "Francisco Souza",
+  "license": "ISC",
+  "bugs": {
+    "url": "https://github.com/fsouza/prettierd/issues"
+  },
+  "homepage": "https://github.com/fsouza/prettierd",
+  "devDependencies": {
+    "@types/node": "^20.12.7",
+    "@types/prettier": "^3.0.0",
+    "typescript": "^5.4.5"
+  },
+  "dependencies": {
+    "core_d": "^6.1.0",
+    "prettier": "^3.2.5"
+  },
+  "files": [
+    "bin",
+    "dist",
+    "LICENSE",
+    "README.md"
+  ],
+  "optionalDependencies": {
+    "@babel/parser": "^7.24.4",
+    "@typescript-eslint/typescript-estree": "^7.6.0"
+  }
+}
diff --git a/pkgs/by-name/pr/prettierd/package.nix b/pkgs/by-name/pr/prettierd/package.nix
new file mode 100644
index 000000000000..1025a90fbd37
--- /dev/null
+++ b/pkgs/by-name/pr/prettierd/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs,
+  fetchYarnDeps,
+}:
+mkYarnPackage rec {
+  pname = "prettierd";
+  version = "0.25.3";
+
+  src = fetchFromGitHub {
+    owner = "fsouza";
+    repo = "prettierd";
+    rev = "v${version}";
+    hash = "sha256-3lvFZ5/p+1kPnHIR2PlQtCY3SVo1rs8IuBigLaabxAE=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-Ti2b102pzUKB6Xy3LwZ7DlrnW0cRscgNLTUIAKz+6Us=";
+  };
+
+  packageJSON = ./package.json;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    runHook preBuild
+    export HOME=$(mktemp -d)
+    yarn --offline build
+    runHook postBuild
+  '';
+
+  # prettierd needs to be wrapped with nodejs so that it can be executed
+  postInstall = ''
+    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin"
+  '';
+
+  doDist = false;
+
+  meta = {
+    mainProgram = "prettierd";
+    description = "Prettier, as a daemon, for improved formatting speed";
+    homepage = "https://github.com/fsouza/prettierd";
+    license = lib.licenses.isc;
+    changelog = "https://github.com/fsouza/prettierd/blob/${src.rev}/CHANGELOG.md";
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      NotAShelf
+      n3oney
+    ];
+  };
+}
diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
deleted file mode 100644
index bf7ab9e69203..000000000000
--- a/pkgs/development/tools/prettierd/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, mkYarnPackage
-, fetchFromGitHub
-, makeWrapper
-, nodejs
-, fetchYarnDeps
-,
-}:
-mkYarnPackage rec {
-  pname = "prettierd";
-  version = "0.25.3";
-
-  src = fetchFromGitHub {
-    owner = "fsouza";
-    repo = "prettierd";
-    rev = "v${version}";
-    hash = "sha256-3lvFZ5/p+1kPnHIR2PlQtCY3SVo1rs8IuBigLaabxAE=";
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-Ti2b102pzUKB6Xy3LwZ7DlrnW0cRscgNLTUIAKz+6Us=";
-  };
-
-  packageJSON = ./package.json;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildPhase = ''
-    runHook preBuild
-    export HOME=$(mktemp -d)
-    yarn --offline build
-    runHook postBuild
-  '';
-
-  # prettierd needs to be wrapped with nodejs so that it can be executed
-  postInstall = ''
-    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin"
-  '';
-
-  doDist = false;
-
-  meta = with lib; {
-    mainProgram = "prettierd";
-    description = "Prettier, as a daemon, for improved formatting speed";
-    homepage = "https://github.com/fsouza/prettierd";
-    license = licenses.isc;
-    changelog = "https://github.com/fsouza/prettierd/blob/${src.rev}/CHANGELOG.md";
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ NotAShelf n3oney ];
-  };
-}
diff --git a/pkgs/development/tools/prettierd/package.json b/pkgs/development/tools/prettierd/package.json
deleted file mode 100644
index 085e4ab73f7c..000000000000
--- a/pkgs/development/tools/prettierd/package.json
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  "name": "@fsouza/prettierd",
-  "version": "0.25.3",
-  "description": "prettier, as a daemon",
-  "bin": {
-    "prettierd": "./bin/prettierd"
-  },
-  "scripts": {
-    "prepare": "yarn build",
-    "build": "tsc -b",
-    "run": "node bin/prettierd",
-    "start": "node bin/prettierd start",
-    "prettier:check": "prettier --check .",
-    "prettier:fix": "prettier --write ."
-  },
-  "repository": {
-    "type": "git",
-    "url": "git+https://github.com/fsouza/prettierd.git"
-  },
-  "author": "Francisco Souza",
-  "license": "ISC",
-  "bugs": {
-    "url": "https://github.com/fsouza/prettierd/issues"
-  },
-  "homepage": "https://github.com/fsouza/prettierd",
-  "devDependencies": {
-    "@types/node": "^20.12.7",
-    "@types/prettier": "^3.0.0",
-    "typescript": "^5.4.5"
-  },
-  "dependencies": {
-    "core_d": "^6.1.0",
-    "prettier": "^3.2.5"
-  },
-  "files": [
-    "bin",
-    "dist",
-    "LICENSE",
-    "README.md"
-  ],
-  "optionalDependencies": {
-    "@babel/parser": "^7.24.4",
-    "@typescript-eslint/typescript-estree": "^7.6.0"
-  }
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13e3e0892afe..fd40337eb96e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11870,8 +11870,6 @@ with pkgs;
 
   pretender = callPackage ../tools/security/pretender { };
 
-  prettierd = callPackage ../development/tools/prettierd { };
-
   pretty-simple = callPackage ../development/tools/pretty-simple { };
 
   prettyping = callPackage ../tools/networking/prettyping { };
