From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snyk: move to by-name
Date: Sun, 22 Sep 2024 13:59:20 +0000
Message-ID: <343726.patch.6a8ee1c9f9a2@nixpkgs.nixlore.dev>
In-Reply-To: <343726@nixpkgs.nixlore.dev>
References: <343726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343726/commits/6a8ee1c9f9a27b04ba03e75e5924f2778d12dac0
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snyk/package.nix              | 51 +++++++++++++++++++
 .../tools/analysis/snyk/default.nix           | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/sn/snyk/package.nix
 delete mode 100644 pkgs/development/tools/analysis/snyk/default.nix

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
new file mode 100644
index 000000000000..b974fd0ee5f7
--- /dev/null
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  stdenv,
+  testers,
+  snyk,
+}:
+
+let
+  version = "1.1293.1";
+in
+buildNpmPackage {
+  pname = "snyk";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "snyk";
+    repo = "cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Vgt9h0LLIC5I9NZZKKWD9b1xnNOSkxApLxSGf2C0ODk=";
+  };
+
+  npmDepsHash = "sha256-1YtyQg14vj85KtOXP93vLkqIMmT+8DAJdG/ql+1ooyU=";
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"version": "1.0.0-monorepo"' '"version": "${version}"'
+  '';
+
+  env.NIX_CFLAGS_COMPILE =
+    # Fix error: no member named 'aligned_alloc' in the global namespace
+    lib.optionalString (
+      stdenv.isDarwin && stdenv.isx86_64
+    ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
+
+  npmBuildScript = "build:prod";
+
+  passthru.tests.version = testers.testVersion {
+    package = snyk;
+  };
+
+  meta = {
+    description = "Scans and monitors projects for security vulnerabilities";
+    homepage = "https://snyk.io";
+    changelog = "https://github.com/snyk/cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ momeemt ];
+    mainProgram = "snyk";
+  };
+}
diff --git a/pkgs/development/tools/analysis/snyk/default.nix b/pkgs/development/tools/analysis/snyk/default.nix
deleted file mode 100644
index b974fd0ee5f7..000000000000
--- a/pkgs/development/tools/analysis/snyk/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  stdenv,
-  testers,
-  snyk,
-}:
-
-let
-  version = "1.1293.1";
-in
-buildNpmPackage {
-  pname = "snyk";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "snyk";
-    repo = "cli";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Vgt9h0LLIC5I9NZZKKWD9b1xnNOSkxApLxSGf2C0ODk=";
-  };
-
-  npmDepsHash = "sha256-1YtyQg14vj85KtOXP93vLkqIMmT+8DAJdG/ql+1ooyU=";
-
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"version": "1.0.0-monorepo"' '"version": "${version}"'
-  '';
-
-  env.NIX_CFLAGS_COMPILE =
-    # Fix error: no member named 'aligned_alloc' in the global namespace
-    lib.optionalString (
-      stdenv.isDarwin && stdenv.isx86_64
-    ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
-
-  npmBuildScript = "build:prod";
-
-  passthru.tests.version = testers.testVersion {
-    package = snyk;
-  };
-
-  meta = {
-    description = "Scans and monitors projects for security vulnerabilities";
-    homepage = "https://snyk.io";
-    changelog = "https://github.com/snyk/cli/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ momeemt ];
-    mainProgram = "snyk";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..f25003c6fc5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18638,8 +18638,6 @@ with pkgs;
 
   snore = callPackage ../tools/misc/snore { };
 
-  snyk = callPackage ../development/tools/analysis/snyk { };
-
   snzip = callPackage ../tools/archivers/snzip { };
 
   snowman = qt5.callPackage ../development/tools/analysis/snowman { };
