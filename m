From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/fusion: add tests
Date: Mon, 04 Nov 2024 09:28:21 +0000
Message-ID: <353616.patch.03138ec3a960@nixpkgs.nixlore.dev>
In-Reply-To: <353616@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616/commits/03138ec3a9603495c55fb42feccaf1bb51417227
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/fusion.nix             | 33 ++++++++++++++++++++++++++++++
 pkgs/by-name/fu/fusion/package.nix | 10 ++++++++-
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/fusion.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cea2865718d8..0adbb2734437 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -366,6 +366,7 @@ in {
   fsck = handleTest ./fsck.nix {};
   fsck-systemd-stage-1 = handleTest ./fsck.nix { systemdStage1 = true; };
   ft2-clone = handleTest ./ft2-clone.nix {};
+  fusion = handleTest ./fusion.nix {};
   legit = handleTest ./legit.nix {};
   mimir = handleTest ./mimir.nix {};
   gancio = handleTest ./gancio.nix {};
diff --git a/nixos/tests/fusion.nix b/nixos/tests/fusion.nix
new file mode 100644
index 000000000000..5ddd807f216e
--- /dev/null
+++ b/nixos/tests/fusion.nix
@@ -0,0 +1,33 @@
+import ./make-test-python.nix (
+  let
+    password = "much-secure-so-password";
+  in
+  { lib, ... }:
+  {
+    name = "fusion";
+    meta.maintainers = with lib.maintainers; [ pluiedev ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        networking.firewall.enable = false;
+        networking.useDHCP = false;
+
+        services.fusion = {
+          enable = true;
+
+          # WARNING: Never EVER do this in production.
+          passwordFile = pkgs.writeText "fusion-test-password" password;
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("network-online.target")
+      machine.wait_for_open_port(8080)
+
+      # Try logging in
+      machine.succeed('curl -X POST -H "Content-Type: application/json" --data \'{"password":"${password}"}\' 127.0.0.1:8080/api/sessions')
+      machine.wait_for_console_text('"status":201')
+    '';
+  }
+)
diff --git a/pkgs/by-name/fu/fusion/package.nix b/pkgs/by-name/fu/fusion/package.nix
index 57db6b10c5d2..e003e8e2bc50 100644
--- a/pkgs/by-name/fu/fusion/package.nix
+++ b/pkgs/by-name/fu/fusion/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
   buildGoModule,
   mockgen,
+  nixosTests,
   nix-update-script,
 }:
 buildGoModule rec {
@@ -55,7 +57,13 @@ buildGoModule rec {
     mv $out/bin/server $out/bin/fusion
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      inherit (nixosTests) fusion;
+    };
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Lightweight, self-hosted friendly RSS aggregator and reader";
