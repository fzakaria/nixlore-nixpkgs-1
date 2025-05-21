From: "am-on" <am-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] wordfence-cli: init at 5.0.1
Date: Wed, 21 May 2025 15:26:08 +0000
Message-ID: <409458.patch.662e4e10b412@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458/commits/662e4e10b412c759d8a512cec1f4bdf3f5a0f054
X-GitHub-Login: am-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../manual/release-notes/rl-2511.section.md   |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/wordfence-cli.nix                 | 25 ++++++++
 pkgs/tools/security/wordfence-cli/default.nix | 60 +++++++++++++++++++
 .../security/wordfence-cli/library.patch      | 17 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 7 files changed, 111 insertions(+)
 create mode 100644 nixos/tests/wordfence-cli.nix
 create mode 100644 pkgs/tools/security/wordfence-cli/default.nix
 create mode 100644 pkgs/tools/security/wordfence-cli/library.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 07e651ba7564..36e7fa5d45ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1338,6 +1338,11 @@
     name = "alyaeanyx";
     keys = [ { fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE"; } ];
   };
+  am-on = {
+    name = "Amon Stopinšek";
+    github = "am-on";
+    githubId = 8530224;
+  };
   amadaluzia = {
     email = "amad@atl.tools";
     github = "amadaluzia";
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 794c0dc6a633..7a60fd7258dc 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -11,6 +11,7 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
+- [wordfence-cli](https://github.com/wordfence/wordfence-cli), Wordfence malware and vulnerability scanner command line utility.
 
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 03a736fdd7dc..5763d7a9e574 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1466,6 +1466,7 @@ in
   wmderland = handleTest ./wmderland.nix { };
   workout-tracker = handleTest ./workout-tracker.nix { };
   wpa_supplicant = import ./wpa_supplicant.nix { inherit pkgs runTest; };
+  wordfence-cli = handleTest ./wordfence-cli.nix { };
   wordpress = runTest ./wordpress.nix;
   wrappers = handleTest ./wrappers.nix { };
   writefreely = import ./web-apps/writefreely.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/wordfence-cli.nix b/nixos/tests/wordfence-cli.nix
new file mode 100644
index 000000000000..3eb03a54ff8f
--- /dev/null
+++ b/nixos/tests/wordfence-cli.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+
+  {
+    name = "wordfence-cli";
+    meta.maintainers = with lib.maintainers; [ am-on ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [
+          wordfence-cli
+        ];
+
+      };
+
+    testScript = ''
+      start_all()
+
+      output = machine.succeed("wordfence --version")
+      assert "PCRE Supported: Yes" in output
+      assert "Vectorscan Supported: Yes" in output
+    '';
+  }
+)
diff --git a/pkgs/tools/security/wordfence-cli/default.nix b/pkgs/tools/security/wordfence-cli/default.nix
new file mode 100644
index 000000000000..62e005c4ee47
--- /dev/null
+++ b/pkgs/tools/security/wordfence-cli/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pkg-config,
+  pcre,
+  hyperscan,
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
diff --git a/pkgs/tools/security/wordfence-cli/library.patch b/pkgs/tools/security/wordfence-cli/library.patch
new file mode 100644
index 000000000000..b22030a3cffd
--- /dev/null
+++ b/pkgs/tools/security/wordfence-cli/library.patch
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2790d8fe6aa7..1664593b5b38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4708,6 +4708,8 @@ with pkgs;
     callPackage ../development/tools/continuous-integration/woodpecker/server.nix
       { };
 
+  wordfence-cli = callPackage ../tools/security/wordfence-cli { };
+
   wpscan = callPackage ../tools/security/wpscan { };
 
   testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
