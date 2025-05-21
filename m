From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Use passthru.tests instead of NixOs tests
Date: Wed, 21 May 2025 15:26:09 +0000
Message-ID: <409458.patch.99bcdc466e1e@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/99bcdc466e1ec0ca67321b46d89c8e0d271d4cf0
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 -
 nixos/tests/wordfence-cli.nix                 | 25 --------------
 pkgs/tools/security/wordfence-cli/default.nix | 33 +++++++++++++++++++
 3 files changed, 33 insertions(+), 26 deletions(-)
 delete mode 100644 nixos/tests/wordfence-cli.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5763d7a9e574..03a736fdd7dc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1466,7 +1466,6 @@ in
   wmderland = handleTest ./wmderland.nix { };
   workout-tracker = handleTest ./workout-tracker.nix { };
   wpa_supplicant = import ./wpa_supplicant.nix { inherit pkgs runTest; };
-  wordfence-cli = handleTest ./wordfence-cli.nix { };
   wordpress = runTest ./wordpress.nix;
   wrappers = handleTest ./wrappers.nix { };
   writefreely = import ./web-apps/writefreely.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/wordfence-cli.nix b/nixos/tests/wordfence-cli.nix
deleted file mode 100644
index 3eb03a54ff8f..000000000000
--- a/nixos/tests/wordfence-cli.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-
-  {
-    name = "wordfence-cli";
-    meta.maintainers = with lib.maintainers; [ am-on ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = with pkgs; [
-          wordfence-cli
-        ];
-
-      };
-
-    testScript = ''
-      start_all()
-
-      output = machine.succeed("wordfence --version")
-      assert "PCRE Supported: Yes" in output
-      assert "Vectorscan Supported: Yes" in output
-    '';
-  }
-)
diff --git a/pkgs/tools/security/wordfence-cli/default.nix b/pkgs/tools/security/wordfence-cli/default.nix
index 62e005c4ee47..d08a9010f499 100644
--- a/pkgs/tools/security/wordfence-cli/default.nix
+++ b/pkgs/tools/security/wordfence-cli/default.nix
@@ -5,6 +5,9 @@
   pkg-config,
   pcre,
   hyperscan,
+  testers,
+  runCommand,
+  wordfence-cli,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -45,6 +48,36 @@ python3Packages.buildPythonApplication rec {
   format = "pyproject";
   doCheck = false;
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = wordfence-cli;
+      command = "wordfence --version";
+      version = "Wordfence CLI ${version}";
+    };
+
+    pcreSupported =
+      runCommand "wordfence-cli-pcre-supported"
+        {
+          nativeBuildInputs = [ wordfence-cli ];
+        }
+        ''
+          out=$(wordfence --version)
+          echo "$out" | grep -F "PCRE Supported: Yes"
+          touch $out
+        '';
+
+    vectorscanSupported =
+      runCommand "wordfence-cli-vectorscan-supported"
+        {
+          nativeBuildInputs = [ wordfence-cli ];
+        }
+        ''
+          out=$(wordfence --version)
+          echo "$out" | grep -F "Vectorscan Supported: Yes"
+          touch $out
+        '';
+  };
+
   meta = with lib; {
     description = "Wordfence malware and vulnerability scanner command line utility";
     homepage = "https://github.com/wordfence/wordfence-cli";
