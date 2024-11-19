From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/android-translation-layer: init
Date: Tue, 19 Nov 2024 10:49:56 +0000
Message-ID: <357220.patch.ca255779a78f@nixpkgs.nixlore.dev>
In-Reply-To: <357220@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220/commits/ca255779a78fc7467084c17e29e4d8c348003140
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/android-translation-layer.nix     | 40 +++++++++++++++++++
 .../an/android-translation-layer/package.nix  |  5 +++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/tests/android-translation-layer.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 82d53c0613c6..0a29946aeeef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -208,6 +208,7 @@ in
   amazon-init-shell = runTest ./amazon-init-shell.nix;
   amazon-ssm-agent = runTest ./amazon-ssm-agent.nix;
   amd-sev = runTest ./amd-sev.nix;
+  android-translation-layer = runTest ./android-translation-layer.nix;
   angie-api = runTest ./angie-api.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
   anubis = runTest ./anubis.nix;
diff --git a/nixos/tests/android-translation-layer.nix b/nixos/tests/android-translation-layer.nix
new file mode 100644
index 000000000000..49d683c1aa22
--- /dev/null
+++ b/nixos/tests/android-translation-layer.nix
@@ -0,0 +1,40 @@
+{ pkgs, lib, ... }:
+let
+  # Example Android app
+  demoApp = pkgs.fetchurl {
+    url = "https://gitlab.com/android_translation_layer/atl_test_apks/-/raw/061e32a3172c8167b1746768d098f0e62d8f564b/demo_app.apk";
+    hash = "sha256-aXxLZEAMNsL6nL4r2N9rVsbBPmf3+gFGmgo3kZjdo4s=";
+  };
+in
+{
+  name = "android-translation-layer";
+  meta.maintainers = with pkgs.lib.maintainers; [ onny ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+      ];
+
+      services.xserver.enable = true;
+
+      environment = {
+        systemPackages = [ pkgs.android-translation-layer ];
+      };
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("launch android translation layer demo app"):
+        machine.succeed("android-translation-layer ${demoApp} >&2 &")
+        machine.sleep(10)
+        machine.wait_for_text(r"hello PoC world!")
+        machine.screenshot("atl_demo_app")
+
+    machine.succeed("pkill -f android-translation-layer")
+  '';
+}
diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 31fa820e8e6d..98dc236170db 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -24,6 +24,7 @@
   alsa-lib,
   makeWrapper,
   replaceVars,
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -86,6 +87,10 @@ stdenv.mkDerivation {
       --prefix LD_LIBRARY_PATH : ${art-standalone}/lib/art
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) android-translation-layer;
+  };
+
   meta = {
     description = "Translation layer that allows running Android apps on a Linux system";
     homepage = "https://gitlab.com/android_translation_layer/android_translation_layer";
