From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/espanso: add espanso integration tests for x11 and wayland
Date: Thu, 10 Jul 2025 01:22:30 +0000
Message-ID: <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
In-Reply-To: <423931@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931/commits/6267196d63a16d347fb48812f6a0df21ad4328d1
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/espanso.nix |  1 -
 nixos/tests/all-tests.nix                   |  4 +
 nixos/tests/espanso.nix                     | 86 +++++++++++++++++++++
 pkgs/by-name/es/espanso/package.nix         | 19 ++++-
 4 files changed, 106 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/espanso.nix

diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
index 251789701d42..5dd9ed080001 100644
--- a/nixos/modules/services/desktops/espanso.nix
+++ b/nixos/modules/services/desktops/espanso.nix
@@ -32,7 +32,6 @@ in
       source = lib.getExe (
         pkgs.espanso-wayland.override { securityWrapperPath = config.security.wrapperDir; }
       );
-
     };
     systemd.user.services.espanso = {
       description = "Espanso daemon";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0b4b244b263b..e10d6fd9cba1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -523,6 +523,10 @@ in
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
   ersatztv = handleTest ./ersatztv.nix { };
+  espanso = import ./espanso.nix {
+    inherit (pkgs) lib;
+    inherit runTest;
+  };
   esphome = runTest ./esphome.nix;
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/espanso.nix b/nixos/tests/espanso.nix
new file mode 100644
index 000000000000..eb4bc6f2020b
--- /dev/null
+++ b/nixos/tests/espanso.nix
@@ -0,0 +1,86 @@
+{ lib, runTest }:
+let
+  makeTest =
+    conf:
+    runTest {
+      name = "espanso";
+      meta.maintainers = with lib.maintainers; [ n8henrie ];
+
+      nodes.machine =
+        let
+          base =
+            { pkgs, config, ... }:
+            {
+              imports = [ ./common/user-account.nix ];
+              services.espanso.enable = true;
+              system.activationScripts.espanso-config = {
+                deps = [ "users" ];
+                text =
+                  let
+                    confdir = "${config.users.users.alice.home}/.config/espanso";
+                    espanso_conf =
+                      let
+                        settingsFormat = pkgs.formats.yaml { };
+                      in
+                      settingsFormat.generate "base.yaml" {
+                        matches = [
+                          {
+                            trigger = ":nixostest";
+                            replace = "My NixOS Test Passed!";
+                          }
+                        ];
+                      };
+                  in
+                  ''
+                    mkdir -p ${confdir}/{config,match}
+                    touch ${confdir}/config/default.yml
+                    cp ${espanso_conf} ${confdir}/match/base.yml
+                    chown -R ${config.users.users.alice.name} ${confdir}
+                  '';
+              };
+            };
+        in
+        lib.mkMerge [
+          base
+          conf
+        ];
+
+      enableOCR = true;
+      testScript = ''
+        machine.wait_for_unit("graphical.target")
+        machine.wait_for_text("Espanso is running!")
+        machine.send_chars(":nixostest")
+        machine.wait_for_text("My NixOS Test Passed!")
+      '';
+    };
+in
+{
+  x11 = makeTest {
+    imports = [ ./common/x11.nix ];
+    test-support.displayManager.auto.user = "alice";
+    users.users.alice.extraGroups = [ "input" ];
+  };
+  wayland = makeTest (
+    { pkgs, config, ... }:
+    {
+      programs.sway.enable = true;
+      services = {
+        greetd =
+          let
+            initial_session = {
+              user = config.users.users.alice.name;
+              command = lib.getExe pkgs.sway;
+            };
+          in
+          {
+            enable = true;
+            settings = {
+              inherit initial_session;
+              default_session = initial_session;
+            };
+          };
+        espanso.package = pkgs.espanso-wayland;
+      };
+    }
+  );
+}
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index f2f22eb08ac3..8bc53454b0da 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -26,6 +26,8 @@
   waylandSupport ? false,
   x11Support ? stdenv.hostPlatform.isLinux,
   testers,
+  nixosTests,
+  fetchpatch,
 }:
 # espanso does not support building with both X11 and Wayland support at the same time
 assert stdenv.hostPlatform.isLinux -> x11Support != waylandSupport;
@@ -88,6 +90,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
+  patches = [
+    # remove when version > 2.3.0
+    (fetchpatch {
+      name = "fix-welcome-screen-expansion.patch";
+      url = "https://github.com/espanso/espanso/commit/5d5fc84df695d628d1d9c3e7e3854c2991a64d64.patch";
+      hash = "sha256-dhoqq0V8b8mGvZvPInHiHKGmGDDFO/SH5HqMY7EA134=";
+    })
+  ];
+
   postPatch =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace scripts/create_bundle.sh \
@@ -132,9 +143,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit waylandSupport;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      inherit (finalAttrs) version;
+    tests = nixosTests.espanso // {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        inherit (finalAttrs) version;
+      };
     };
     updateScript = nix-update-script { };
   };
