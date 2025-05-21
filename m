From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Try using self for passthru.tests
Date: Wed, 21 May 2025 15:26:11 +0000
Message-ID: <409458.patch.427787619545@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/427787619545b67add096d978ae0b7cc14566a8f
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/package.nix | 144 +++++++++++-----------
 1 file changed, 73 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
index d08a9010f499..ee1d5b738eab 100644
--- a/pkgs/by-name/wo/wordfence-cli/package.nix
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -7,87 +7,89 @@
   hyperscan,
   testers,
   runCommand,
-  wordfence-cli,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "wordfence-cli";
-  version = "5.0.1";
+let
+  self = python3Packages.buildPythonApplication rec {
+    pname = "wordfence-cli";
+    version = "5.0.1";
 
-  src = fetchFromGitHub {
-    owner = "wordfence";
-    repo = "wordfence-cli";
-    rev = "v${version}";
-    sha256 = "13hb1xikm8824hhfmv9ggmmkp637yfkf7z58338p66z9l7hsjq1i";
-  };
+    src = fetchFromGitHub {
+      owner = "wordfence";
+      repo = "wordfence-cli";
+      rev = "v${version}";
+      sha256 = "13hb1xikm8824hhfmv9ggmmkp637yfkf7z58338p66z9l7hsjq1i";
+    };
 
-  nativeBuildInputs = with python3Packages; [
-    pkg-config
-    setuptools
-    pip
-    pcre
-    hyperscan
-  ];
+    nativeBuildInputs = with python3Packages; [
+      pkg-config
+      setuptools
+      pip
+      pcre
+      hyperscan
+    ];
 
-  propagatedBuildInputs = with python3Packages; [
-    packaging
-    requests
-    pymysql
-  ];
+    propagatedBuildInputs = with python3Packages; [
+      packaging
+      requests
+      pymysql
+    ];
 
-  patches = [
-    ./library.patch
-  ];
+    patches = [
+      ./library.patch
+    ];
 
-  postPatch = ''
-    substituteInPlace wordfence/util/library.py \
-      --replace '@PCRE_OUT@' "${pcre.out}" \
-      --replace '@HS_OUT@'  "${hyperscan.out}"
-  '';
+    postPatch = ''
+      substituteInPlace wordfence/util/library.py \
+        --replace '@PCRE_OUT@' "${pcre.out}" \
+        --replace '@HS_OUT@'  "${hyperscan.out}"
+    '';
 
-  format = "pyproject";
-  doCheck = false;
+    format = "pyproject";
+    doCheck = false;
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = wordfence-cli;
-      command = "wordfence --version";
-      version = "Wordfence CLI ${version}";
-    };
+    passthru.tests = {
+      version = testers.testVersion {
+        package = self;
+        command = "wordfence --version";
+        version = "Wordfence CLI ${version}";
+      };
 
-    pcreSupported =
-      runCommand "wordfence-cli-pcre-supported"
-        {
-          nativeBuildInputs = [ wordfence-cli ];
-        }
-        ''
-          out=$(wordfence --version)
-          echo "$out" | grep -F "PCRE Supported: Yes"
-          touch $out
-        '';
+      pcreSupported =
+        runCommand "wordfence-cli-pcre-supported"
+          {
+            nativeBuildInputs = [ self ];
+          }
+          ''
+            out=$(wordfence --version)
+            echo "$out" | grep -F "PCRE Supported: Yes"
+            touch $out
+          '';
 
-    vectorscanSupported =
-      runCommand "wordfence-cli-vectorscan-supported"
-        {
-          nativeBuildInputs = [ wordfence-cli ];
-        }
-        ''
-          out=$(wordfence --version)
-          echo "$out" | grep -F "Vectorscan Supported: Yes"
-          touch $out
-        '';
-  };
+      vectorscanSupported =
+        runCommand "wordfence-cli-vectorscan-supported"
+          {
+            nativeBuildInputs = [ self ];
+          }
+          ''
+            out=$(wordfence --version)
+            echo "$out" | grep -F "Vectorscan Supported: Yes"
+            touch $out
+          '';
+    };
 
-  meta = with lib; {
-    description = "Wordfence malware and vulnerability scanner command line utility";
-    homepage = "https://github.com/wordfence/wordfence-cli";
-    changelog = "https://github.com/wordfence/wordfence-cli/releases";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      am-on
-    ];
-    platforms = [
-      "x86_64-linux"
-    ];
+    meta = with lib; {
+      description = "Wordfence malware and vulnerability scanner command line utility";
+      homepage = "https://github.com/wordfence/wordfence-cli";
+      changelog = "https://github.com/wordfence/wordfence-cli/releases";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [
+        am-on
+      ];
+      platforms = [
+        "x86_64-linux"
+      ];
+    };
   };
-}
+in
+self
