From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel-bin: init at 2.49.0
Date: Thu, 04 Apr 2024 06:43:03 +0000
Message-ID: <301460.patch.86feeaf277ae@nixpkgs.nixlore.dev>
In-Reply-To: <301460@nixpkgs.nixlore.dev>
References: <301460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301460/commits/86feeaf277ae3865223489eb7ebdff6204670f7f
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/web-apps/zitadel.nix        | 92 +++++++++++++++++++++++++
 pkgs/by-name/zi/zitadel-bin/package.nix | 50 ++++++++++++++
 3 files changed, 143 insertions(+)
 create mode 100644 nixos/tests/web-apps/zitadel.nix
 create mode 100644 pkgs/by-name/zi/zitadel-bin/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6f78d68730c9..4a4d0ed4d98d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1025,6 +1025,7 @@ in {
   zeronet-conservancy = handleTest ./zeronet-conservancy.nix {};
   zfs = handleTest ./zfs.nix {};
   zigbee2mqtt = handleTest ./zigbee2mqtt.nix {};
+  zitadel = handleTest ./web-apps/zitadel.nix {};
   zoneminder = handleTest ./zoneminder.nix {};
   zookeeper = handleTest ./zookeeper.nix {};
   zram-generator = handleTest ./zram-generator.nix {};
diff --git a/nixos/tests/web-apps/zitadel.nix b/nixos/tests/web-apps/zitadel.nix
new file mode 100644
index 000000000000..9924b87e90de
--- /dev/null
+++ b/nixos/tests/web-apps/zitadel.nix
@@ -0,0 +1,92 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "zitadel";
+
+    meta.maintainers = with lib.maintainers; [ bhankas ];
+
+    nodes.machine =
+      { config, ... }:
+      {
+        virtualisation.memorySize = 2048;
+
+        environment.etc."zitadel/zitadel.env".text = ''
+          foobar
+        '';
+
+        services = {
+          postgresql = {
+            enable = true;
+            ensureUsers = [
+              {
+                name = "postgres";
+                ensureClauses = {
+                  login = true;
+                  superuser = true;
+                  createrole = true;
+                  createdb = true;
+                };
+              }
+              {
+                name = "zitadel";
+                ensureClauses = {
+                  login = true;
+                  createrole = true;
+                  createdb = true;
+                };
+              }
+            ];
+          };
+
+          zitadel = {
+            enable = true;
+            package = pkgs.zitadel-bin;
+            openFirewall = false;
+            tlsMode = "disabled";
+            masterKeyFile = "/etc/zitadel/zitadel.env";
+            settings = {
+              Port = 8080;
+              ExternalDomain = "https://foo.bar.com";
+            };
+            steps = {
+              bhankas = {
+                InstanceName = "testinstance";
+                Org.Human = {
+                  UserName = "userName";
+                  FirstName = "fName";
+                  LastName = "lName";
+                };
+              };
+            };
+          };
+        };
+
+        systemd.services.zitadel.environment = {
+          ZITADEL_DATABASE_POSTGRES_HOST = "localhost";
+          ZITADEL_DATABASE_POSTGRES_PORT = "5432";
+          ZITADEL_DATABASE_POSTGRES_DATABASE = "zitadel";
+          ZITADEL_DATABASE_POSTGRES_USER_USERNAME = "zitadel";
+          ZITADEL_DATABASE_POSTGRES_USER_PASSWORD = "zitadel";
+          ZITADEL_DATABASE_POSTGRES_USER_SSL_MODE = "disable";
+          ZITADEL_DATABASE_POSTGRES_ADMIN_USERNAME = "postgres";
+          ZITADEL_DATABASE_POSTGRES_ADMIN_SSL_MODE = "postgres";
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("zitadel.service")
+      machine.wait_for_open_port(8080)
+      machine.sleep(5)
+
+      with subtest("zitadel bin works"):
+          machine.succeed("${lib.getExe pkgs.zitadel-bin} ready")
+
+      with subtest("zitadel service starts"):
+          machine.wait_until_succeeds(
+              "curl -sSfL http://localhost:8080/ > /dev/null",
+              timeout=30
+          )
+    '';
+  }
+)
diff --git a/pkgs/by-name/zi/zitadel-bin/package.nix b/pkgs/by-name/zi/zitadel-bin/package.nix
new file mode 100644
index 000000000000..eae79ea632c0
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel-bin/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zitadel-bin";
+  version = "2.49.0";
+  system =
+    if stdenv.isLinux && stdenv.isx86_64 then
+      "linux-amd64"
+    else if stdenv.isLinux && stdenv.isAarch64 then
+      "linux-arm64"
+    else
+      "";
+
+  src = fetchurl {
+    url = "https://github.com/zitadel/zitadel/releases/download/v${finalAttrs.version}/zitadel-${finalAttrs.system}.tar.gz";
+
+    hash =
+      if stdenv.isLinux && stdenv.isAarch64 then
+        "sha256-JPOLtXnmA+LW2X8ZCRSjZLdsYJCUof8dcV0pZX0lXNY="
+      else if stdenv.isLinux && stdenv.isx86_64 then
+        "sha256-PuDSXmvqHEUzqKbJ11PZ7W9Q8snhmawPUT8QfDm0TcA="
+      else
+        builtins.throw "Unsupported platform, please contact Nixpkgs maintainers for zitadel package";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    tar -xf $src
+    runHook preInstall
+    install -D zitadel-${finalAttrs.system}/zitadel $out/bin/zitadel
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Identity and access management platform";
+    homepage = "https://zitadel.com/";
+    downloadPage = "https://github.com/zitadel/zitadel/releases";
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    maintainers = with maintainers; [ bhankas ];
+    mainProgram = "zitadel";
+  };
+})
