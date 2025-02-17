From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 08:24:59 +0000
Message-ID: <382774.patch.b0452113b8c0@nixpkgs.nixlore.dev>
In-Reply-To: <382774@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774/commits/b0452113b8c06b5cc0cb6e1f54dba185a77a2093
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/js/jsonschema-cli/package.nix

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
new file mode 100644
index 000000000000..5ab7d62dc14a
--- /dev/null
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+  testers,
+  jsonschema-cli,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jsonschema-cli";
+  version = "0.29.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-kpdvvCnMsHfogXmAqNeo1Cl1hZtCPHqkfhYm8ipWToo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Yti1KKJDRXMhDo84/ymZk2AkWp9HtU2LW2h63gfzIGY=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru = {
+    tests = {
+      simple = runCommand "${pname}-test" { } ''
+        ${lib.getExe jsonschema-cli} <(echo '{"maxLength": 5}') --instance <(echo '"exact"') > $out
+      '';
+
+      failed =
+        runCommand "${pname}-fail"
+          {
+            failed = testers.testBuildFailure (
+              runCommand "fail" { } ''
+                ${lib.getExe jsonschema-cli} <(echo '{"maxLength": 5}') --instance <(echo '"longer"') > $out
+              ''
+            );
+          }
+          ''
+            grep -F '"longer" is longer than 5 characters' $failed/result
+            [[ 1 = $(cat $failed/testBuildFailure.exit) ]]
+            touch $out
+          '';
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "A fast command-line tool for JSON Schema validation";
+    homepage = "https://github.com/Stranger6667/jsonschema";
+    changelog = "https://github.com/Stranger6667/jsonschema/releases/tag/rust-v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "jsonschema-cli";
+  };
+}
