From: "Rylee Randall" <rylee.randall@livepreso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-plugin-sql-cst: init at 0.12.2
Date: Thu, 23 Jan 2025 08:43:41 +0000
Message-ID: <376044.patch.d0e1fd731217@nixpkgs.nixlore.dev>
In-Reply-To: <376044@nixpkgs.nixlore.dev>
References: <376044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376044/commits/d0e1fd73121746fc0b60d337e59f279a565bf741
X-GitHub-Login: ibrokemypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../pr/prettier-plugin-sql-cst/package.nix    | 47 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dedf71ae8518..f309538da7f0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9830,6 +9830,11 @@
     githubId = 3661115;
     name = "Ingo Blechschmidt";
   };
+  ibrokemypie = {
+    github = "ibrokemypie";
+    githubId = 7827846;
+    name = "ibrokemypie";
+  };
   icedborn = {
     email = "github.envenomed@dralias.com";
     github = "icedborn";
diff --git a/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
new file mode 100644
index 000000000000..9656c6728ba5
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  npmHooks,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-sql-cst";
+  version = "0.12.2";
+  passthru.updateScript = nix-update-script { };
+
+  src = fetchFromGitHub {
+    owner = "nene";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-00d5cm6upvUga46r75r5GNQ1aFgNwC4w125kAjJcH2w=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-U939eT+3LQDDcj843K9qV1CtxWdslS/PtsjwYvYdgvk=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    # Needed for executing package.json scripts
+    nodejs
+    npmHooks.npmInstallHook
+  ];
+
+  # Causes the build to fail due to dependencies not available offline
+  dontNpmPrune = true;
+
+  meta = {
+    description = "Prettier SQL plugin that uses sql-parser-cst";
+    homepage = "https://github.com/nene/prettier-plugin-sql-cst?tab=readme-ov-file";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ibrokemypie ];
+    mainProgram = "lib/node_modules/prettier-plugin-sql-cst/dist/index.js ";
+  };
+})
