From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 18:23:14 +0000
Message-ID: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
In-Reply-To: <334924@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924/commits/ce2e243ad9afde41433c69ff7ca044de4567e368
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 42 ++++++++++++++++++-
 .../test/addTmateBreakpoint.nix               |  1 +
 .../trivial-builders/test/default.nix         |  3 ++
 pkgs/top-level/stage.nix                      |  2 +-
 4 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/trivial-builders/test/addTmateBreakpoint.nix

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index c5b27e85e5bb..646b213ce7bf 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1,4 +1,4 @@
-{ lib, config, stdenv, stdenvNoCC, jq, lndir, runtimeShell, shellcheck-minimal }:
+{ lib, config, stdenv, stdenvNoCC, jq, lndir, unixtools, tmate, runtimeShell, shellcheck-minimal }:
 
 let
   inherit (lib)
@@ -602,6 +602,46 @@ rec {
     ln -s ${lib.getBin drv}/bin $out/bin
   '';
 
+  /*
+    Adds a hook to the nativeBuildInputs of a derivation which will provide an
+    SSH session via tmate to the build environment, for interactive
+    debugging
+
+    Example:
+
+    # Spawn a tmate session after the `buildPhase` of the `hello` derivation
+    addTmateBreakpoint (pkgs.hello.overrideAttrs { buildPhase = "exit 1;"; })
+  */
+  addTmateBreakpoint = let
+    tmateWrapper = writeShellScript "tmate" "${tmate}/bin/tmate -F";
+    flags = if stdenv.hostPlatform.isDarwin then "-qeF ./tmpfile" else "-qefc";
+    warningMessage = "addTmateBreakpoint in use, ignore the sha256 warning and do not leak these build logs, otherwise unauthorized ssh access to the build sandbox may occur";
+    hook = lib.warn warningMessage (makeSetupHook {} (writeTextFile {
+      name = "hook.sh";
+      text = ''
+        breakpointHookTmate() {
+          local red='\033[0;31m'
+          local no_color='\033[0m'
+
+          echo -e "''${red}build failed in ''${curPhase} with exit code ''${exitCode}''${no_color}"
+          echo -e "''${red}### WARNING ###''${no_color}"
+          echo -e "''${red}${warningMessage}''${no_color}"
+
+          printf "To attach using tmate:\n\n"
+          ${unixtools.script}/bin/script ${flags} "${tmateWrapper}"
+        }
+        failureHooks+=(breakpointHookTmate)
+      '';
+    }));
+  in drv: drv.overrideAttrs (old: {
+    name = "${drv.name}-addTmateBreakpoint-${builtins.unsafeDiscardStringContext (lib.substring 0 12 (baseNameOf drv.drvPath))}";
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      hook
+    ];
+    outputHash = "";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  });
 
   # Docs in doc/build-helpers/special/makesetuphook.section.md
   # See https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs.makeSetupHook
diff --git a/pkgs/build-support/trivial-builders/test/addTmateBreakpoint.nix b/pkgs/build-support/trivial-builders/test/addTmateBreakpoint.nix
new file mode 100644
index 000000000000..b78088f41632
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/addTmateBreakpoint.nix
@@ -0,0 +1 @@
+{ addTmateBreakpoint, hello }: (addTmateBreakpoint hello).overrideAttrs { postPatch = "exit 1"; }
diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index e1ed0be72bf3..0c48ae9406ee 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -33,4 +33,7 @@ recurseIntoAttrs {
     inherit (references) samples;
   };
   writeTextFile = callPackage ./write-text-file.nix {};
+  manualTesting = lib.dontRecurseIntoAttrs {
+    addTmateBreakpoint = callPackage ./addTmateBreakpoint.nix {};
+  };
 }
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 265ab242d86d..8266669c6924 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -114,7 +114,7 @@ let
       inherit lib;
       inherit (self) config;
       inherit (self) runtimeShell stdenv stdenvNoCC;
-      inherit (self.pkgsBuildHost) jq shellcheck-minimal;
+      inherit (self.pkgsBuildHost) jq shellcheck-minimal unixtools tmate;
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
 
