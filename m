From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/dawarich: init
Date: Wed, 09 Jul 2025 18:59:30 +0000
Message-ID: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867/commits/23d92890e0d321445d0a2b8c0f91878ed1cc13ab
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/web-apps/dawarich.nix    | 77 ++++++++++++++++++++++++++++
 pkgs/by-name/da/dawarich/package.nix |  5 +-
 3 files changed, 82 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/web-apps/dawarich.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index de8d859f876c..d5949a4cde49 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -445,6 +445,7 @@ in
   darling-dmg = runTest ./darling-dmg.nix;
   dashy = runTest ./web-apps/dashy.nix;
   davis = runTest ./davis.nix;
+  dawarich = runTest ./web-apps/dawarich.nix;
   db-rest = runTest ./db-rest.nix;
   dconf = runTest ./dconf.nix;
   ddns-updater = runTest ./ddns-updater.nix;
diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
new file mode 100644
index 000000000000..2bc7679c9853
--- /dev/null
+++ b/nixos/tests/web-apps/dawarich.nix
@@ -0,0 +1,77 @@
+{ ... }:
+{
+  name = "dawarich-nixos";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.dawarich = {
+        enable = true;
+        localDomain = "localhost";
+      };
+
+      environment.etc.geojson.source = pkgs.fetchurl {
+        url = "https://github.com/Freika/dawarich/raw/8c24764aa56a084e980e21bc2ffd13a72fd611db/spec/fixtures/files/geojson/export.json";
+        hash = "sha256-qI00E5ixKTRJduAD+qB3JzvrpoJmC55llNtSiPVyxz4=";
+      };
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("dawarich.target")
+
+    machine.wait_for_open_port(3000) # Web
+    machine.succeed("curl --fail http://localhost/")
+
+    # Get API key via ruby console
+    api_key = machine.succeed("dawarich-rails runner \"puts User.find_by(email: 'demo@dawarich.app').api_key\"").strip().split("\n")[-1]
+
+    res = machine.succeed(f"curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/users/me")
+    user_data = json.loads(res)
+    assert user_data['user']['email'] == 'demo@dawarich.app'
+
+    example_point = {
+      "locations": [
+        {
+          "type": "Feature",
+          "geometry": {
+            "type": "Point",
+            "coordinates": [
+              -122.40530871,
+              37.74430413
+            ]
+          },
+          "properties": {
+            "battery_state": "full",
+            "battery_level": 0.7,
+            "wifi": "dawarich_home",
+            "timestamp": "2025-01-17T21:03:01Z",
+            "horizontal_accuracy": 5,
+            "vertical_accuracy": -1,
+            "altitude": 0,
+            "speed": 92.088,
+            "speed_accuracy": 0,
+            "course": 27.07,
+            "course_accuracy": 0,
+            "track_id": "799F32F5-89BB-45FB-A639-098B1B95B09F",
+            "device_id": "8D5D4197-245B-4619-A88B-2049100ADE46"
+          }
+        }
+      ]
+    }
+    machine.succeed(f"curl -f -H 'Authorization: Bearer {api_key}' --json '{json.dumps(example_point)}' http://localhost/api/v1/points")
+
+    res = machine.succeed(f"curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/points")
+    assert len(json.loads(res)) == 1
+
+    # Test watcher job import
+    import_dir = "/var/lib/dawarich/imports/watched/demo@dawarich.app"
+    machine.succeed(f"mkdir -p {import_dir} && cp /etc/geojson {import_dir}/example.json")
+
+    machine.succeed('dawarich-rails runner "Import::WatcherJob.perform_now"')
+    # job runs in the background so doesn't update immediately
+    res = machine.wait_until_succeeds(f"curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/points | grep '\"id\":2'")
+    assert len(json.loads(res)) == 11
+  '';
+}
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 823662d22d1b..81154d401d6d 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -4,6 +4,7 @@
   bundlerEnv,
   fetchFromGitHub,
   fetchNpmDeps,
+  nixosTests,
   nodejs,
   npmHooks,
   ruby_3_4,
@@ -121,7 +122,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    # TODO tests
+    tests = {
+      inherit (nixosTests) dawarich;
+    };
     # run with: nix-shell ./maintainers/scripts/update.nix --argstr package dawarich
     updateScript = ./update.sh;
   };
