From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evillimiter: modernize
Date: Fri, 01 Nov 2024 20:02:39 +0000
Message-ID: <352969.patch.5b787fd860ab@nixpkgs.nixlore.dev>
In-Reply-To: <352969@nixpkgs.nixlore.dev>
References: <352969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352969/commits/5b787fd860ab40521bbdfb9854426dc76afe94cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evillimiter/package.nix       | 50 +++++++++++++++++
 pkgs/tools/networking/evillimiter/default.nix | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ev/evillimiter/package.nix
 delete mode 100644 pkgs/tools/networking/evillimiter/default.nix

diff --git a/pkgs/by-name/ev/evillimiter/package.nix b/pkgs/by-name/ev/evillimiter/package.nix
new file mode 100644
index 000000000000..9f4fb0bfc2f4
--- /dev/null
+++ b/pkgs/by-name/ev/evillimiter/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  iproute2,
+  iptables,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "evillimiter";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bitbrute";
+    repo = "evillimiter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-h6BReZcDW2UYaYYVQVgV0T91/+CsGuZf+J+boUhjCtA=";
+  };
+
+  build-system = with python3Packages; [ setuptools-scm ];
+
+  dependencies = with python3Packages; [
+    colorama
+    iproute2
+    iptables
+    netaddr
+    netifaces
+    scapy
+    terminaltables
+    tqdm
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+   meta = with lib; {
+    description = "Tool that monitors, analyzes and limits the bandwidth";
+    longDescription = ''
+      A tool to monitor, analyze and limit the bandwidth (upload/download) of
+      devices on your local network without physical or administrative access.
+      evillimiter employs ARP spoofing and traffic shaping to throttle the
+      bandwidth of hosts on the network.
+    '';
+    homepage = "https://github.com/bitbrute/evillimiter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "evillimiter";
+  };
+}
diff --git a/pkgs/tools/networking/evillimiter/default.nix b/pkgs/tools/networking/evillimiter/default.nix
deleted file mode 100644
index a96151a3355f..000000000000
--- a/pkgs/tools/networking/evillimiter/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, colorama
-, iproute2
-, iptables
-, netaddr
-, netifaces
-, scapy
-, terminaltables
-, tqdm
-}:
-
-buildPythonApplication rec {
-  pname = "evillimiter";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "bitbrute";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1l0acd4a36wzz1gyc6mcw3zpagyi2mc425c6d4c6anq3jxwm3847";
-  };
-
-  propagatedBuildInputs = [
-    colorama
-    iproute2
-    iptables
-    netaddr
-    netifaces
-    scapy
-    terminaltables
-    tqdm
-  ];
-
-  # no tests present
-  doCheck = false;
-
-  pythonImportsCheck = [ "evillimiter.evillimiter" ];
-
-  meta = with lib; {
-    description = "Tool that monitors, analyzes and limits the bandwidth";
-    mainProgram = "evillimiter";
-    longDescription = ''
-      A tool to monitor, analyze and limit the bandwidth (upload/download) of
-      devices on your local network without physical or administrative access.
-      evillimiter employs ARP spoofing and traffic shaping to throttle the
-      bandwidth of hosts on the network.
-    '';
-    homepage = "https://github.com/bitbrute/evillimiter";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a060ec069721..13e2c5a9939e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7328,8 +7328,6 @@ with pkgs;
 
   eventstat = callPackage ../os-specific/linux/eventstat { };
 
-  evillimiter = python3Packages.callPackage ../tools/networking/evillimiter { };
-
   evtest = callPackage ../applications/misc/evtest { };
 
   evtest-qt = libsForQt5.callPackage ../applications/misc/evtest-qt { };
