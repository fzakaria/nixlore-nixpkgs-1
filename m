From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] json-schema-catalog-rs: init at 0.1.1
Date: Sun, 25 May 2025 10:00:58 +0000
Message-ID: <410753.patch.b8815f185664@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/b8815f185664cf102af3b0babf04b82d85c1d19e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c598c6d5762b5c10ef0dd098d7a9feac52f3494a)
---
 .../js/json-schema-catalog-rs/package.nix     | 42 +++++++++++++++
 .../js/json-schema-catalog-rs/test-run.nix    | 54 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/js/json-schema-catalog-rs/package.nix
 create mode 100644 pkgs/by-name/js/json-schema-catalog-rs/test-run.nix

diff --git a/pkgs/by-name/js/json-schema-catalog-rs/package.nix b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
new file mode 100644
index 000000000000..5fd10d430fab
--- /dev/null
+++ b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
@@ -0,0 +1,42 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "json-schema-catalog-rs";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "roberth";
+    repo = "json-schema-catalog-rs";
+    tag = finalAttrs.version;
+    hash = "sha256-BbEPpolv2aoKFlfZ6A+CmUlr5sySGIqRlv3rLgf1VkA=";
+  };
+
+  cargoHash = "sha256-YI2LN2DBzC1B5wCZOrGAZi/hkKHoAm6xLkdJ+8DDFo8=";
+
+  passthru = {
+    tests = {
+      run = callPackage ./test-run.nix { json-schema-catalog-rs = finalAttrs.finalPackage; };
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "CLI for working with JSON Schema Catalogs";
+    longDescription = ''
+      A JSON Schema Catalog file provides a mapping from schema URIs to schema locations.
+      By constructing and using a catalog, you can avoid the need to download and parse schemas from the internet.
+      This is particularly useful when working with large schemas or when you need to work, test or build offline.
+    '';
+    homepage = "https://github.com/roberth/json-schema-catalog-rs";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.roberth ];
+    mainProgram = "json-schema-catalog";
+  };
+})
diff --git a/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
new file mode 100644
index 000000000000..0b2cce62e208
--- /dev/null
+++ b/pkgs/by-name/js/json-schema-catalog-rs/test-run.nix
@@ -0,0 +1,54 @@
+{
+  json-schema-catalog-rs,
+  runCommand,
+}:
+let
+
+  sample = builtins.toFile "example-schema.json" (
+    builtins.toJSON {
+      "$schema" = "http://json-schema.org/draft-07/schema#";
+      "$id" = "https://example.com/example-2.9.json";
+      "title" = "Example Schema";
+    }
+  );
+
+in
+runCommand "json-schema-catalog-rs-test-run"
+  {
+    nativeBuildInputs = [
+      json-schema-catalog-rs
+    ];
+    inherit sample;
+    expectedOutput = ''
+      {
+        "groups": [
+          {
+            "baseLocation": "/nix/store",
+            "name": "Example Schema",
+            "schemas": [
+              {
+                "id": "https://example.com/example-2.9.json",
+                "location": "${baseNameOf sample}"
+              }
+            ]
+          }
+        ],
+        "name": "Catalog"
+      }
+    '';
+    passAsFile = [
+      "expectedOutput"
+    ];
+  }
+  ''
+    set -u
+
+    # Test version
+    json-schema-catalog --version | grep ${json-schema-catalog-rs.version}
+
+    # Test a simple command
+    json-schema-catalog new "$sample" > out.json
+    diff -U3 "$expectedOutputPath" out.json
+
+    touch $out
+  ''
