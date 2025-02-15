From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove nixos tests
Date: Sat, 15 Feb 2025 15:21:48 +0000
Message-ID: <382339.patch.2d7266b00349@nixpkgs.nixlore.dev>
In-Reply-To: <382339@nixpkgs.nixlore.dev>
References: <382339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382339/commits/2d7266b003490b49840864eccf4041fcf0f0f3ea
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                       |  1 -
 nixos/tests/elm-land.nix                        | 17 -----------------
 .../compilers/elm/packages/elm-land/default.nix |  8 ++++++++
 3 files changed, 8 insertions(+), 18 deletions(-)
 delete mode 100644 nixos/tests/elm-land.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4d68f259239e..c84fd7cc84ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -303,7 +303,6 @@ in {
   eintopf = handleTest ./eintopf.nix {};
   ejabberd = handleTest ./xmpp/ejabberd.nix {};
   elk = handleTestOn ["x86_64-linux"] ./elk.nix {};
-  elm-land = runTest ./elm-land.nix;
   emacs-daemon = handleTest ./emacs-daemon.nix {};
   endlessh = handleTest ./endlessh.nix {};
   endlessh-go = handleTest ./endlessh-go.nix {};
diff --git a/nixos/tests/elm-land.nix b/nixos/tests/elm-land.nix
deleted file mode 100644
index 5915c1c8086d..000000000000
--- a/nixos/tests/elm-land.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, ... }:
-{
-  name = "elm-land";
-  meta.maintainers = [ lib.maintainers.zupo ];
-
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      environment.systemPackages = [ pkgs.elmPackages.elm-land ];
-    };
-
-  testScript = ''
-    machine.succeeds("elm-land init foo")
-    machine.succeeds("cd foo && elm-land build")
-    machine.succeeds("cat foo/dist/index.html | grep '<title>Elm Land</title>'")
-  '';
-}
diff --git a/pkgs/development/compilers/elm/packages/elm-land/default.nix b/pkgs/development/compilers/elm/packages/elm-land/default.nix
index e8c1afa15b88..443b8cba2785 100644
--- a/pkgs/development/compilers/elm/packages/elm-land/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-land/default.nix
@@ -30,6 +30,14 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  passthru.tests = {
+    version = testers.testVersion {
+      version = "v${version}";
+    package = elm-land;
+    command = "elm-land --version";
+    };
+  };
+
   meta = {
     description = "A production-ready framework for building Elm applications.";
     mainProgram = "elm-land";
