From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] polaris: 0.14.3 -> 0.15.0
Date: Wed, 05 Feb 2025 15:50:35 +0000
Message-ID: <379645.patch.31341d516296@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645/commits/31341d516296b9c283986078a8a7d555d8bbd501
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/agersant/polaris/blob/master/CHANGELOG.md
---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/services/misc/polaris.nix       |  5 ++-
 nixos/tests/polaris.nix                       |  5 +--
 pkgs/servers/polaris/default.nix              | 32 ++++++++++---------
 4 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 33ddeb022e95..5004600830a5 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -282,6 +282,8 @@
 
 - `uwsgi` no longer supports Python 2 plugins.
 
+- `polaris` v0.15.0 will migrate the database to its new schema. Some config settings may have been renamed and are now stabilized. The open-api docs have been moved from `/swagger` to `/api-docs`.
+
 - `asusd` has been upgraded to version 6 which supports multiple aura devices. To account for this, the single `auraConfig` configuration option has been replaced with `auraConfigs` which is an attribute set of config options per each device. The config files may also be now specified as either source files or text strings; to account for this you will need to specify that `text` is used for your existing configs, e.g.:
   ```diff
   -services.asusd.asusdConfig = '''file contents'''
diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
index c6aebe1cc66c..2d3ff185de78 100644
--- a/nixos/modules/services/misc/polaris.nix
+++ b/nixos/modules/services/misc/polaris.nix
@@ -49,7 +49,8 @@ in
         description = ''
           Contents for the TOML Polaris config, applied each start.
           Although poorly documented, an example may be found here:
-          [test-config.toml](https://github.com/agersant/polaris/blob/374d0ca56fc0a466d797a4b252e2078607476797/test-data/config.toml)
+          [CONFIGURATION.md](https://github.com/agersant/polaris/blob/46aed8096ee9d8702b5a98e6f3b1ff5db2bfc32a/docs/CONFIGURATION.md#format)
+          [test-config.toml](https://github.com/agersant/polaris/blob/46aed8096ee9d8702b5a98e6f3b1ff5db2bfc32a/test-data/config.toml)
         '';
         example = lib.literalExpression ''
           {
@@ -101,6 +102,8 @@ in
             cfg.port
             "--database"
             "/var/lib/${StateDirectory}/db.sqlite"
+            "--data"
+            "/var/lib/${StateDirectory}/data"
             "--cache"
             "/var/cache/${CacheDirectory}"
           ]
diff --git a/nixos/tests/polaris.nix b/nixos/tests/polaris.nix
index 3a530996d63a..66e8d6b2570f 100644
--- a/nixos/tests/polaris.nix
+++ b/nixos/tests/polaris.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix (
           settings.users = [
             {
               name = "test_user";
-              password = "very_secret_password";
+              initial_password = "very_secret_password";
               admin = true;
             }
           ];
@@ -26,7 +26,8 @@ import ./make-test-python.nix (
       machine.wait_for_unit("polaris.service")
       machine.wait_for_open_port(5050)
       machine.succeed("curl http://localhost:5050/api/version")
-      machine.succeed("curl -X GET http://localhost:5050/api/initial_setup -H  'accept: application/json' | jq -e '.has_any_users == true'")
+      machine.succeed("curl -X GET http://localhost:5050/api/initial_setup -H 'accept: application/json' | jq -e '.has_any_users == true'")
+      machine.succeed("curl -X GET http://localhost:5050/api-docs")
     '';
   }
 )
diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index 0746ab26bca4..12292dfa88a5 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "polaris";
-  version = "0.14.3";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "agersant";
     repo = "polaris";
-    rev = version;
-    hash = "sha256-2GHYIlEzRS7KXahdrxMjyIcPCNw8gXJw5/4ZpB/zT3Y=";
+    tag = version;
+    hash = "sha256-uwYNyco4IY6lF+QSVEOVVhZCJ4nRkj8gsgRA0UydLHU=";
 
     # The polaris version upstream in Cargo.lock is "0.0.0".
     # We're unable to simply patch it in the patch phase due to
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-bVXz/rSfkmdQlAa3B4zamZebpRBOkch6zNOFiyEQBbY=";
+  cargoHash = "sha256-EUUxKLLdXgNp7GWTWAkzdNHKogu4Voo8wjeFFzM9iEg=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.Security
@@ -40,25 +40,26 @@ rustPlatform.buildRustPackage rec {
   # Compile-time environment variables for where to find assets needed at runtime
   env = {
     POLARIS_WEB_DIR = "${polaris-web}/share/polaris-web";
-    POLARIS_SWAGGER_DIR = "${placeholder "out"}/share/polaris-swagger";
   };
 
-  postInstall = ''
-    mkdir -p $out/share
-    cp -a docs/swagger $out/share/polaris-swagger
-  '';
-
   preCheck = ''
     # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
     ulimit -n 4096
+    # to debug bumps
+    export RUST_BACKTRACE=1
   '';
 
+  checkFlags = [
+    # requires network
+    "--skip=server::test::settings::put_settings_golden_path"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
-  passthru.tests = nixosTests.polaris;
+  passthru.tests.nixos = nixosTests.polaris;
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Self-host your music collection, and access it from any computer and mobile device";
     longDescription = ''
       Polaris is a FOSS music streaming application, designed to let you enjoy your music collection
@@ -67,9 +68,10 @@ rustPlatform.buildRustPackage rec {
       The only requirement is that your computer stays on while it streams your music!
     '';
     homepage = "https://github.com/agersant/polaris";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pbsds ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/agersant/polaris/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    platforms = lib.platforms.unix;
     mainProgram = "polaris";
   };
 }
