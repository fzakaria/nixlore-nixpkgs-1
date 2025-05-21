From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Move to pkgs/by-name
Date: Wed, 21 May 2025 15:26:10 +0000
Message-ID: <409458.patch.ca6c875fc58d@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/ca6c875fc58d126ad188bf41970c7420225b2f31
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordfence-cli/library.patch   | 17 ++++
 pkgs/by-name/wo/wordfence-cli/package.nix     | 93 +++++++++++++++++++
 pkgs/tools/security/wordfence-cli/default.nix | 93 -------------------
 .../security/wordfence-cli/library.patch      | 17 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 110 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/wo/wordfence-cli/library.patch
 create mode 100644 pkgs/by-name/wo/wordfence-cli/package.nix
 delete mode 100644 pkgs/tools/security/wordfence-cli/default.nix
 delete mode 100644 pkgs/tools/security/wordfence-cli/library.patch

diff --git a/pkgs/by-name/wo/wordfence-cli/library.patch b/pkgs/by-name/wo/wordfence-cli/library.patch
new file mode 100644
index 000000000000..b22030a3cffd
--- /dev/null
+++ b/pkgs/by-name/wo/wordfence-cli/library.patch
@@ -0,0 +1,17 @@
+--- a/wordfence/util/library.py	2022-01-01 00:00:00.000000000 +0000
++++ b/wordfence/util/library.py	2022-01-01 00:00:00.000000000 +0000
+@@ -8,7 +8,12 @@
+
+
+ def load_library(name: str) -> CDLL:
+-    pathname = find_library(name)
++    if name == "pcre":
++        pathname = "@PCRE_OUT@/lib/libpcre.so"
++    elif name == "hs":
++        pathname = "@HS_OUT@/lib/libhs.so"
++    else:
++        pathname = find_library(name)
+     if pathname is None:
+         raise LibraryNotAvailableException()
+     try:
+
diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
new file mode 100644
index 000000000000..d08a9010f499
--- /dev/null
+++ b/pkgs/by-name/wo/wordfence-cli/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pkg-config,
+  pcre,
+  hyperscan,
+  testers,
+  runCommand,
+  wordfence-cli,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wordfence-cli";
+  version = "5.0.1";
+
+  src = fetchFromGitHub {
+    owner = "wordfence";
+    repo = "wordfence-cli";
+    rev = "v${version}";
+    sha256 = "13hb1xikm8824hhfmv9ggmmkp637yfkf7z58338p66z9l7hsjq1i";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pkg-config
+    setuptools
+    pip
+    pcre
+    hyperscan
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    packaging
+    requests
+    pymysql
+  ];
+
+  patches = [
+    ./library.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace wordfence/util/library.py \
+      --replace '@PCRE_OUT@' "${pcre.out}" \
+      --replace '@HS_OUT@'  "${hyperscan.out}"
+  '';
+
+  format = "pyproject";
+  doCheck = false;
+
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
+  meta = with lib; {
+    description = "Wordfence malware and vulnerability scanner command line utility";
+    homepage = "https://github.com/wordfence/wordfence-cli";
+    changelog = "https://github.com/wordfence/wordfence-cli/releases";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [
+      am-on
+    ];
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/tools/security/wordfence-cli/default.nix b/pkgs/tools/security/wordfence-cli/default.nix
deleted file mode 100644
index d08a9010f499..000000000000
--- a/pkgs/tools/security/wordfence-cli/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  pkg-config,
-  pcre,
-  hyperscan,
-  testers,
-  runCommand,
-  wordfence-cli,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "wordfence-cli";
-  version = "5.0.1";
-
-  src = fetchFromGitHub {
-    owner = "wordfence";
-    repo = "wordfence-cli";
-    rev = "v${version}";
-    sha256 = "13hb1xikm8824hhfmv9ggmmkp637yfkf7z58338p66z9l7hsjq1i";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    pkg-config
-    setuptools
-    pip
-    pcre
-    hyperscan
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    packaging
-    requests
-    pymysql
-  ];
-
-  patches = [
-    ./library.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace wordfence/util/library.py \
-      --replace '@PCRE_OUT@' "${pcre.out}" \
-      --replace '@HS_OUT@'  "${hyperscan.out}"
-  '';
-
-  format = "pyproject";
-  doCheck = false;
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = wordfence-cli;
-      command = "wordfence --version";
-      version = "Wordfence CLI ${version}";
-    };
-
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
-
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
-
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
-  };
-}
diff --git a/pkgs/tools/security/wordfence-cli/library.patch b/pkgs/tools/security/wordfence-cli/library.patch
deleted file mode 100644
index b22030a3cffd..000000000000
--- a/pkgs/tools/security/wordfence-cli/library.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/wordfence/util/library.py	2022-01-01 00:00:00.000000000 +0000
-+++ b/wordfence/util/library.py	2022-01-01 00:00:00.000000000 +0000
-@@ -8,7 +8,12 @@
-
-
- def load_library(name: str) -> CDLL:
--    pathname = find_library(name)
-+    if name == "pcre":
-+        pathname = "@PCRE_OUT@/lib/libpcre.so"
-+    elif name == "hs":
-+        pathname = "@HS_OUT@/lib/libhs.so"
-+    else:
-+        pathname = find_library(name)
-     if pathname is None:
-         raise LibraryNotAvailableException()
-     try:
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1664593b5b38..2790d8fe6aa7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4708,8 +4708,6 @@ with pkgs;
     callPackage ../development/tools/continuous-integration/woodpecker/server.nix
       { };
 
-  wordfence-cli = callPackage ../tools/security/wordfence-cli { };
-
   wpscan = callPackage ../tools/security/wpscan { };
 
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
