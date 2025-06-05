From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/graphhopper: init tests
Date: Thu, 05 Jun 2025 20:47:35 +0000
Message-ID: <414333.patch.425b71013da0@nixpkgs.nixlore.dev>
In-Reply-To: <414333@nixpkgs.nixlore.dev>
References: <414333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414333/commits/425b71013da0e40fb38d2b09f2d8f8e0748c4eda
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/graphhopper.nix             | 36 +++++++++++++++++++++++++
 pkgs/by-name/gr/graphhopper/package.nix | 14 ++++++----
 3 files changed, 46 insertions(+), 5 deletions(-)
 create mode 100644 nixos/tests/graphhopper.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b92e76ed60af..028154eaedf6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -596,6 +596,7 @@ in
   gotify-server = runTest ./gotify-server.nix;
   gotosocial = runTest ./web-apps/gotosocial.nix;
   grafana = handleTest ./grafana { };
+  graphhopper = runTest ./graphhopper.nix;
   graphite = runTest ./graphite.nix;
   grav = runTest ./web-apps/grav.nix;
   graylog = runTest ./graylog.nix;
diff --git a/nixos/tests/graphhopper.nix b/nixos/tests/graphhopper.nix
new file mode 100644
index 000000000000..bc6a24de88b4
--- /dev/null
+++ b/nixos/tests/graphhopper.nix
@@ -0,0 +1,36 @@
+{ pkgs, lib, ... }:
+let
+  osm-data = pkgs.fetchurl {
+    url = "https://download.geofabrik.de/antarctica-140101.osm.pbf";
+    hash = "sha256-6wxFxsCnKYotddUCsv3ioe8k+EhDViMG3jbtDMwbXsw=";
+  };
+  gtfs-data = pkgs.fetchurl {
+    url = "https://github.com/google/transit/blob/master/gtfs/spec/en/examples/sample-feed-1.zip?raw=true";
+    hash = "sha256-RkBPkbj4Ur8QN/eQGrwhXZHRu+KkNixbAqP5ztU8jWU=";
+  };
+in
+{
+  name = "graphhopper";
+  meta.maintainers = [ lib.maintainers.baileylu ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.graphhopper = {
+        enable = true;
+        datareaderFile = osm-data;
+        gtfsFile = gtfs-data;
+      };
+    };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("graphhopper.service")
+
+    machine.wait_for_open_port(8989)
+    machine.wait_for_open_port(8990)
+
+    machine.wait_until_succeeds("curl -s --max-time 0.5 localhost:8990/healthcheck")
+  '';
+}
diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
index b4dd2b989b11..bf7c464311dc 100644
--- a/pkgs/by-name/gr/graphhopper/package.nix
+++ b/pkgs/by-name/gr/graphhopper/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   fetchurl,
   lib,
+  nixosTests,
   stdenv,
   testers,
 
@@ -144,11 +145,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = ./update.nu;
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      # `graphhopper --version` does not work as the source does not specify `Implementation-Version`
-      command = "graphhopper --help";
-      version = "graphhopper-web-${version.major}-SNAPSHOT.jar";
+    tests = {
+      nixos = nixosTests.graphhopper;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        # `graphhopper --version` does not work as the source does not specify `Implementation-Version`
+        command = "graphhopper --help";
+        version = "graphhopper-web-${version.major}-SNAPSHOT.jar";
+      };
     };
   };
 })
