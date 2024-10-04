From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firebase-tools: moved to by-name
Date: Fri, 04 Oct 2024 14:39:45 +0000
Message-ID: <346442.patch.77328f117997@nixpkgs.nixlore.dev>
In-Reply-To: <346442@nixpkgs.nixlore.dev>
References: <346442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346442/commits/77328f117997dd801e7cbb8e221018b15b94062f
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix    | 49 +++++++++++++++++++
 .../tools/firebase-tools/default.nix          | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/fi/firebase-tools/package.nix
 delete mode 100644 pkgs/development/tools/firebase-tools/default.nix

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
new file mode 100644
index 000000000000..22085eb49017
--- /dev/null
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  python3,
+  xcbuild,
+}:
+
+let
+  version = "13.20.2";
+  src = fetchFromGitHub {
+    owner = "firebase";
+    repo = "firebase-tools";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-FIflfCSTXm7J2WectS175vc0ccztWa4tE2E2kcbhwJg=";
+  };
+in
+buildNpmPackage {
+  pname = "firebase-tools";
+  inherit version src;
+
+  npmDepsHash = "sha256-qEerq6rFBN6HmzDS4xQJorzmzapBV/WhzCwG3rHU458=";
+
+  postPatch = ''
+    ln -s npm-shrinkwrap.json package-lock.json
+  '';
+
+  nativeBuildInputs =
+    [
+      python3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild
+    ];
+
+  env = {
+    PUPPETEER_SKIP_DOWNLOAD = true;
+  };
+
+  meta = {
+    changelog = "https://github.com/firebase/firebase-tools/blob/${src.rev}/CHANGELOG.md";
+    description = "Manage, and deploy your Firebase project from the command line";
+    homepage = "https://github.com/firebase/firebase-tools";
+    license = lib.licenses.mit;
+    mainProgram = "firebase";
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/firebase-tools/default.nix b/pkgs/development/tools/firebase-tools/default.nix
deleted file mode 100644
index 22085eb49017..000000000000
--- a/pkgs/development/tools/firebase-tools/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildNpmPackage,
-  fetchFromGitHub,
-  python3,
-  xcbuild,
-}:
-
-let
-  version = "13.20.2";
-  src = fetchFromGitHub {
-    owner = "firebase";
-    repo = "firebase-tools";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-FIflfCSTXm7J2WectS175vc0ccztWa4tE2E2kcbhwJg=";
-  };
-in
-buildNpmPackage {
-  pname = "firebase-tools";
-  inherit version src;
-
-  npmDepsHash = "sha256-qEerq6rFBN6HmzDS4xQJorzmzapBV/WhzCwG3rHU458=";
-
-  postPatch = ''
-    ln -s npm-shrinkwrap.json package-lock.json
-  '';
-
-  nativeBuildInputs =
-    [
-      python3
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      xcbuild
-    ];
-
-  env = {
-    PUPPETEER_SKIP_DOWNLOAD = true;
-  };
-
-  meta = {
-    changelog = "https://github.com/firebase/firebase-tools/blob/${src.rev}/CHANGELOG.md";
-    description = "Manage, and deploy your Firebase project from the command line";
-    homepage = "https://github.com/firebase/firebase-tools";
-    license = lib.licenses.mit;
-    mainProgram = "firebase";
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4077bd7c430c..916e13bd6ba0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17690,8 +17690,6 @@ with pkgs;
 
   findnewest = callPackage ../development/tools/misc/findnewest { };
 
-  firebase-tools = callPackage ../development/tools/firebase-tools { };
-
   flootty = callPackage ../development/tools/flootty { };
 
   fffuu = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../tools/misc/fffuu { });
