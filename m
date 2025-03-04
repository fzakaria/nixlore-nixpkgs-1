From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] selenium-manager: 4.28.0 -> 4.29.0
Date: Tue, 04 Mar 2025 01:46:23 +0000
Message-ID: <386892.patch.6042e17c1665@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/6042e17c1665cfa5907ed8d74c4346bd5a702a1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../se/selenium-manager/disable-telemetry.patch      |  6 +++---
 pkgs/by-name/se/selenium-manager/package.nix         | 12 +++++-------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/se/selenium-manager/disable-telemetry.patch b/pkgs/by-name/se/selenium-manager/disable-telemetry.patch
index 0591c5b2d438..28db72d7595b 100644
--- a/pkgs/by-name/se/selenium-manager/disable-telemetry.patch
+++ b/pkgs/by-name/se/selenium-manager/disable-telemetry.patch
@@ -1,7 +1,7 @@
-diff --git a/rust/src/config.rs b/rust/src/config.rs
+diff --git a/src/config.rs b/src/config.rs
 index f7cd4f32ec..ec454127be 100644
---- a/rust/src/config.rs
-+++ b/rust/src/config.rs
+--- a/src/config.rs
++++ b/src/config.rs
 @@ -120,7 +120,7 @@ impl ManagerConfig {
              avoid_browser_download: BooleanKey("avoid-browser-download", false).get_value(),
              language_binding: StringKey(vec!["language-binding"], "").get_value(),
diff --git a/pkgs/by-name/se/selenium-manager/package.nix b/pkgs/by-name/se/selenium-manager/package.nix
index 9b33ee7b7672..44f92db58aed 100644
--- a/pkgs/by-name/se/selenium-manager/package.nix
+++ b/pkgs/by-name/se/selenium-manager/package.nix
@@ -7,25 +7,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "selenium-manager";
-  version = "4.28.0";
+  version = "4.29.0";
 
   src = fetchFromGitHub {
     owner = "SeleniumHQ";
     repo = "selenium";
     tag = "selenium-${version}";
-    hash = "sha256-b5xwuZ4lcwLbGhJuEmHYrFXoaTW/M0ABdK3dvbpj8oM=";
+    hash = "sha256-IyMXgYl/TPTpe/Y0pFyJVKj4Mp0xbkg1LSCNHzFL3bE=";
   };
 
+  sourceRoot = "${src.name}/rust";
+
   patches = [
     ./disable-telemetry.patch
   ];
 
-  postPatch = ''
-    cd rust
-  '';
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-hXtF3qFzzM2TqpEP9JWdi7uU5TgFHF9lZO5bmZcEuDk=";
+  cargoHash = "sha256-MgnmEJif4Z4CcmBFkC5BJR67DMGm1ttObtl4LhAFw4g=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.SystemConfiguration
