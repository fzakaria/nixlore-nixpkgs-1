From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cue: migrate to by-name
Date: Thu, 28 Mar 2024 13:59:11 +0000
Message-ID: <299764.patch.4653fbade9b5@nixpkgs.nixlore.dev>
In-Reply-To: <299764@nixpkgs.nixlore.dev>
References: <299764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299764/commits/4653fbade9b5b242da3deedf9430f2c40685709a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix               | 54 +++++++++++++++++++
 pkgs/by-name/cu/cue/tests/001-all-good.nix    | 11 ++++
 pkgs/by-name/cu/cue/validator.nix             | 17 ++++++
 pkgs/development/tools/cue/default.nix        | 54 -------------------
 .../tools/cue/tests/001-all-good.nix          | 11 ----
 pkgs/development/tools/cue/validator.nix      | 17 ------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/cu/cue/package.nix
 create mode 100644 pkgs/by-name/cu/cue/tests/001-all-good.nix
 create mode 100644 pkgs/by-name/cu/cue/validator.nix
 delete mode 100644 pkgs/development/tools/cue/default.nix
 delete mode 100644 pkgs/development/tools/cue/tests/001-all-good.nix
 delete mode 100644 pkgs/development/tools/cue/validator.nix

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
new file mode 100644
index 000000000000..6f86bd745a24
--- /dev/null
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -0,0 +1,54 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, installShellFiles
+, testers
+, cue
+, callPackage
+}:
+
+buildGoModule rec {
+  pname = "cue";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "cue-lang";
+    repo = "cue";
+    rev = "v${version}";
+    hash = "sha256-7gn8/35rpbyzSP4ZM21ig6Wsq5Tp18x1Ex/IVb2iE7k=";
+  };
+
+  vendorHash = "sha256-0OZtKIDdEnQLnSj109EpGvaZvMIy7gPAZ+weHzYKGSg=";
+
+  subPackages = [ "cmd/*" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
+
+  postInstall = ''
+    installShellCompletion --cmd cue \
+      --bash <($out/bin/cue completion bash) \
+      --fish <($out/bin/cue completion fish) \
+      --zsh <($out/bin/cue completion zsh)
+  '';
+
+  passthru = {
+    writeCueValidator = callPackage ./validator.nix { };
+    tests = {
+      test-001-all-good = callPackage ./tests/001-all-good.nix { };
+      version = testers.testVersion {
+        package = cue;
+        command = "cue version";
+      };
+    };
+  };
+
+  meta = with lib;  {
+    description = "A data constraint language which aims to simplify tasks involving defining and using data";
+    homepage = "https://cuelang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "cue";
+  };
+}
diff --git a/pkgs/by-name/cu/cue/tests/001-all-good.nix b/pkgs/by-name/cu/cue/tests/001-all-good.nix
new file mode 100644
index 000000000000..d9919cd7fee4
--- /dev/null
+++ b/pkgs/by-name/cu/cue/tests/001-all-good.nix
@@ -0,0 +1,11 @@
+{ lib
+, cue
+, runCommand
+}:
+
+runCommand "cue-test-001-all-good-${cue.version}" {
+  nativeBuildInputs = [ cue ];
+  meta.timeout = 10;
+} ''
+    cue eval - <<<'a: "all good"' > $out
+  ''
diff --git a/pkgs/by-name/cu/cue/validator.nix b/pkgs/by-name/cu/cue/validator.nix
new file mode 100644
index 000000000000..cddc3fe342b7
--- /dev/null
+++ b/pkgs/by-name/cu/cue/validator.nix
@@ -0,0 +1,17 @@
+{ cue, writeShellScript, lib }:
+# `document` must be a fragment of definition or structure that the input data will be matched against.
+# `document` must exist in the Cue schema file provided (`cueSchemaFile`).
+# The result is a script that can be used to validate the input data (JSON/YAML and more can be supported depending on Cue)
+# against the fragment described by `document` or the whole definition.
+# The script will be strict and enforce concrete values, i.e. partial documents are not supported.
+cueSchemaFile: { document ? null }:
+  writeShellScript "validate-using-cue"
+  ''${cue}/bin/cue \
+      --all-errors \
+      --strict \
+      vet \
+      --concrete \
+      "$1" \
+      ${cueSchemaFile} \
+      ${lib.optionalString (document != null) "-d \"${document}\""}
+  ''
diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
deleted file mode 100644
index 6f86bd745a24..000000000000
--- a/pkgs/development/tools/cue/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, installShellFiles
-, testers
-, cue
-, callPackage
-}:
-
-buildGoModule rec {
-  pname = "cue";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "cue-lang";
-    repo = "cue";
-    rev = "v${version}";
-    hash = "sha256-7gn8/35rpbyzSP4ZM21ig6Wsq5Tp18x1Ex/IVb2iE7k=";
-  };
-
-  vendorHash = "sha256-0OZtKIDdEnQLnSj109EpGvaZvMIy7gPAZ+weHzYKGSg=";
-
-  subPackages = [ "cmd/*" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
-
-  postInstall = ''
-    installShellCompletion --cmd cue \
-      --bash <($out/bin/cue completion bash) \
-      --fish <($out/bin/cue completion fish) \
-      --zsh <($out/bin/cue completion zsh)
-  '';
-
-  passthru = {
-    writeCueValidator = callPackage ./validator.nix { };
-    tests = {
-      test-001-all-good = callPackage ./tests/001-all-good.nix { };
-      version = testers.testVersion {
-        package = cue;
-        command = "cue version";
-      };
-    };
-  };
-
-  meta = with lib;  {
-    description = "A data constraint language which aims to simplify tasks involving defining and using data";
-    homepage = "https://cuelang.org/";
-    license = lib.licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-    mainProgram = "cue";
-  };
-}
diff --git a/pkgs/development/tools/cue/tests/001-all-good.nix b/pkgs/development/tools/cue/tests/001-all-good.nix
deleted file mode 100644
index d9919cd7fee4..000000000000
--- a/pkgs/development/tools/cue/tests/001-all-good.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ lib
-, cue
-, runCommand
-}:
-
-runCommand "cue-test-001-all-good-${cue.version}" {
-  nativeBuildInputs = [ cue ];
-  meta.timeout = 10;
-} ''
-    cue eval - <<<'a: "all good"' > $out
-  ''
diff --git a/pkgs/development/tools/cue/validator.nix b/pkgs/development/tools/cue/validator.nix
deleted file mode 100644
index cddc3fe342b7..000000000000
--- a/pkgs/development/tools/cue/validator.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ cue, writeShellScript, lib }:
-# `document` must be a fragment of definition or structure that the input data will be matched against.
-# `document` must exist in the Cue schema file provided (`cueSchemaFile`).
-# The result is a script that can be used to validate the input data (JSON/YAML and more can be supported depending on Cue)
-# against the fragment described by `document` or the whole definition.
-# The script will be strict and enforce concrete values, i.e. partial documents are not supported.
-cueSchemaFile: { document ? null }:
-  writeShellScript "validate-using-cue"
-  ''${cue}/bin/cue \
-      --all-errors \
-      --strict \
-      vet \
-      --concrete \
-      "$1" \
-      ${cueSchemaFile} \
-      ${lib.optionalString (document != null) "-d \"${document}\""}
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa0a34e2ab76..71b1e419aa93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3678,8 +3678,6 @@ with pkgs;
 
   cudd = callPackage ../development/libraries/cudd { };
 
-  cue = callPackage ../development/tools/cue { };
-
   inherit (cue) writeCueValidator;
 
   cuelsp = callPackage ../development/tools/cuelsp { };
