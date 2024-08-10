From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: enable tests
Date: Sat, 10 Aug 2024 11:02:23 +0000
Message-ID: <333648.patch.669f234040c8@nixpkgs.nixlore.dev>
In-Reply-To: <333648@nixpkgs.nixlore.dev>
References: <333648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333648/commits/669f234040c8bfd32436fbe79f582136d3436ddd
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index 833e10b07572..c1e3c9191423 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -15,8 +15,22 @@ buildGoModule rec {
     hash = "sha256-5L44yqHk2fvSQ7cPGB2gf2lJfQGfIg8g2sGrqDxiyMY=";
   };
 
-  # many tests rely on writable $HOME/.bitrise and require network access
-  doCheck = false;
+  preCheck = ''
+    export HOME=$TMPDIR
+    rm cli/run_test.go # these are all integration tests, depending on network access
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestParseAndValidatePluginFromYML" # looking for `bitrise` in $PATH
+        "TestDownloadPluginBin" # network access
+        "TestClonePluginSrc" # network access
+        "TestStepmanJSONStepLibStepInfo" # network access
+        "TestMoveFileDifferentDevices" # macOS: requires /usr/bin/hdiutil
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   # resolves error: main module (github.com/bitrise-io/bitrise/v2) does not contain package github.com/bitrise-io/bitrise/v2/integrationtests/config
   excludedPackages = [
