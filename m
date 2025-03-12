From: =?utf-8?q?Alberto_Merino_Risue=C3=B1o?= <Alberto.Merino@uclm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-meta-json-schema: init at 7.0.3
Date: Wed, 12 Mar 2025 11:59:37 +0000
Message-ID: <389197.patch.b15d72589b67@nixpkgs.nixlore.dev>
In-Reply-To: <389197@nixpkgs.nixlore.dev>
References: <389197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389197/commits/b15d72589b678447c25177f744a5e217f0097390
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/source-meta-json-schema/package.nix    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/so/source-meta-json-schema/package.nix

diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
new file mode 100644
index 000000000000..0c9b70eaf960
--- /dev/null
+++ b/pkgs/by-name/so/source-meta-json-schema/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+let
+  version = "7.0.3";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "source-meta-json-schema";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "sourcemeta";
+    repo = "jsonschema";
+    rev = "v${version}";
+    hash = "sha256-x/bRLeH76zqcHxYodVrJYtb8CO35D3ZWYxHvvZ3Jg9A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/sourcemeta/jsonschema";
+    description = "The CLI for working with JSON Schema. Covers formatting, linting, testing, bundling, and more for both local development and CI/CD pipelines ";
+    changelog = "https://github.com/sourcemeta/jsonschema/releases";
+    license = with lib.licenses; [
+      agpl3Plus
+    ];
+    maintainers = with lib.maintainers; [
+      amerino
+    ];
+    platforms = lib.platforms.all;
+  };
+})
