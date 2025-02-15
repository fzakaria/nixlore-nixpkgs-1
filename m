From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elm-land: fix elm-land build
Date: Sat, 15 Feb 2025 15:21:46 +0000
Message-ID: <382339.patch.faaf9eff4855@nixpkgs.nixlore.dev>
In-Reply-To: <382339@nixpkgs.nixlore.dev>
References: <382339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382339/commits/faaf9eff4855f22ef98e58569f110b4f6bac1df0
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current elm-land in master is actually broken. It does build, but it
doesn't run. This commit rewrites it from node2nix to buildNpmPackage
and adds a test to confirm it runs.

Previus work:
* https://github.com/NixOS/nixpkgs/pull/344866
* https://github.com/NixOS/nixpkgs/pull/304198
* https://github.com/NixOS/nixpkgs/pull/267725

Refs Thaigersprint/thaigersprint-2025#1
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/elm-land.nix                      | 15 +++++++
 pkgs/development/compilers/elm/default.nix    |  2 +
 .../elm/packages/elm-land/default.nix         | 45 +++++++++++++++++++
 .../compilers/elm/packages/node/default.nix   | 15 -------
 .../elm/packages/node/node-packages.json      |  1 -
 6 files changed, 63 insertions(+), 16 deletions(-)
 create mode 100644 nixos/tests/elm-land.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-land/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c84fd7cc84ed..4d68f259239e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -303,6 +303,7 @@ in {
   eintopf = handleTest ./eintopf.nix {};
   ejabberd = handleTest ./xmpp/ejabberd.nix {};
   elk = handleTestOn ["x86_64-linux"] ./elk.nix {};
+  elm-land = runTest ./elm-land.nix;
   emacs-daemon = handleTest ./emacs-daemon.nix {};
   endlessh = handleTest ./endlessh.nix {};
   endlessh-go = handleTest ./endlessh-go.nix {};
diff --git a/nixos/tests/elm-land.nix b/nixos/tests/elm-land.nix
new file mode 100644
index 000000000000..024326d105ce
--- /dev/null
+++ b/nixos/tests/elm-land.nix
@@ -0,0 +1,15 @@
+{ lib, ... }:
+{
+  name = "elm-land";
+  meta.maintainers = [ lib.maintainers.zupo ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.elmPackages.elm-land ];
+    };
+
+  testScript = ''
+    machine.succeeds("elm-land --version | grep '0.20.1'")
+  '';
+}
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index ca9f37ff5367..dbdc97bef41e 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -47,6 +47,8 @@ lib.makeScope pkgs.newScope
 
       elm-json = callPackage ./packages/elm-json { };
 
+      elm-land = callPackage ./packages/elm-land { };
+
       elm-test-rs = callPackage ./packages/elm-test-rs { };
 
       elm-test = callPackage ./packages/elm-test { };
diff --git a/pkgs/development/compilers/elm/packages/elm-land/default.nix b/pkgs/development/compilers/elm/packages/elm-land/default.nix
new file mode 100644
index 000000000000..5fb9836d64b5
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-land/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  testers,
+  elm-land,
+  nixosTests,
+}:
+
+buildNpmPackage rec {
+  pname = "elm-land";
+  version = "0.20.1";
+
+  src = fetchFromGitHub {
+    owner = "elm-land";
+    repo = "elm-land";
+    rev = "v${version}";
+    hash = "sha256-PFyiVTH2Cek377YZwaCmvDToQCaxWQvJrQkRhyNI2Wg=";
+  };
+
+  npmDepsHash = "sha256-Bg16s0tqEaUT+BbFMKuEtx32rmbZLIILp8Ra/dQGmUg";
+  sourceRoot = "${src.name}/projects/cli";
+
+  dontNpmBuild = true;
+
+  passthru.tests = {
+    version = testers.testVersion {
+      version = "v${version}";
+    package = elm-land;
+    command = "elm-land --version";
+    };
+    integration_test = nixosTests.elm-land;
+  };
+
+  meta = {
+    description = "A production-ready framework for building Elm applications.";
+    mainProgram = "elm-land";
+    homepage = "https://github.com/elm-land/elm-land";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      domenkozar
+      zupo
+    ];
+  };
+}
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index 3d6f550f4331..fa0678a5384e 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -134,21 +134,6 @@ with self; with elmLib; {
 
   elm-pages = import ./elm-pages { inherit nodePkgs pkgs lib makeWrapper; };
 
-  elm-land =
-    let
-      patched = patchNpmElm nodePkgs.elm-land;
-    in
-    patched.override (old: {
-      inherit ESBUILD_BINARY_PATH;
-      meta = with lib; nodePkgs."elm-land".meta // {
-        description = "Production-ready framework for building Elm applications";
-        homepage = "https://elm.land/";
-        license = licenses.bsd3;
-        maintainers = [ maintainers.zupo ];
-      };
-    }
-    );
-
   elm-doc-preview = nodePkgs."elm-doc-preview".overrideAttrs (old: {
     nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ old.nodejs.pkgs.node-gyp-build ];
   });
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
index 8112b01bc9e8..30b2662ba490 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.json
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.json
@@ -3,7 +3,6 @@
   "elm-coverage",
   "elm-doc-preview",
   "@elm-tooling/elm-language-server",
-  "elm-land",
   "elm-live",
   "elm-spa",
   "elm-test",
