From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] nixos/spliit: init tests
Date: Sun, 30 Mar 2025 14:08:21 +0000
Message-ID: <394621.patch.eccdc3ca9fe5@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/eccdc3ca9fe50b48aff3d630ff8df09d1ba8ca60
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/spliit.nix |  4 ++++
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/spliit.nix                     | 21 +++++++++++++++++++++
 pkgs/by-name/sp/spliit/package.nix         |  5 +++++
 4 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/spliit.nix

diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index e9261d4bb61c..01e64b961b12 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -8,6 +8,10 @@ let
   cfg = config.services.spliit;
 in
 {
+  meta = {
+    maintainers = with lib.maintainers; [ qvalentin ];
+  };
+
   options.services.spliit = with lib; {
     enable = mkEnableOption (mdDoc "Spliit bill-splitting web application");
     package = mkPackageOption pkgs "spliit" { };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58bbf8c80a78..cf4c5e2a41a0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1416,6 +1416,7 @@ in
   spacecookie = runTest ./spacecookie.nix;
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark { };
   spiped = runTest ./spiped.nix;
+  spliit = runTest ./spliit.nix;
   sqlite3-to-mysql = runTest ./sqlite3-to-mysql.nix;
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
diff --git a/nixos/tests/spliit.nix b/nixos/tests/spliit.nix
new file mode 100644
index 000000000000..f2b106e7d2cf
--- /dev/null
+++ b/nixos/tests/spliit.nix
@@ -0,0 +1,21 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "spliit";
+    meta.maintainers = with lib.maintainers; [ qvalentin ];
+
+    nodes.machine =
+      { ... }:
+      {
+        services.spliit = {
+          enable = true;
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("spliit.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://127.0.0.1:3000")
+    '';
+  }
+)
diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index be6f06a5f1a5..109e833a0044 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -5,6 +5,7 @@
   openssl,
   prisma,
   prisma-engines,
+  nixosTests,
 }:
 
 buildNpmPackage rec {
@@ -63,6 +64,10 @@ buildNpmPackage rec {
   # Skip postinstall which runs prisma commands
   npmFlags = [ "--ignore-scripts" ];
 
+  passthru.tests = {
+    spliit = nixosTests.spliit;
+  };
+
   meta = {
     description = "Web UI for sharing expenses with your friends and family, a free and Open Source Alternative to Splitwise";
     homepage = "https://spliit.app/";
