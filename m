From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsviz: move to pkgs/by-name
Date: Mon, 21 Apr 2025 18:58:38 +0000
Message-ID: <400601.patch.3953f9442c35@nixpkgs.nixlore.dev>
In-Reply-To: <400601@nixpkgs.nixlore.dev>
References: <400601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400601/commits/3953f9442c350777ad8cc3e25f92217f2fc05f5b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsviz/fix-path.patch       | 18 ++++++++
 pkgs/by-name/dn/dnsviz/package.nix          | 51 +++++++++++++++++++++
 pkgs/tools/networking/dnsviz/default.nix    | 51 ---------------------
 pkgs/tools/networking/dnsviz/fix-path.patch | 18 --------
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/dn/dnsviz/fix-path.patch
 create mode 100644 pkgs/by-name/dn/dnsviz/package.nix
 delete mode 100644 pkgs/tools/networking/dnsviz/default.nix
 delete mode 100644 pkgs/tools/networking/dnsviz/fix-path.patch

diff --git a/pkgs/by-name/dn/dnsviz/fix-path.patch b/pkgs/by-name/dn/dnsviz/fix-path.patch
new file mode 100644
index 000000000000..4dc963dec71f
--- /dev/null
+++ b/pkgs/by-name/dn/dnsviz/fix-path.patch
@@ -0,0 +1,18 @@
+diff --git a/dnsviz/config.py.in b/dnsviz/config.py.in
+index 373fde2..007f0f1 100644
+--- a/dnsviz/config.py.in
++++ b/dnsviz/config.py.in
+@@ -26,12 +26,7 @@
+ import os
+ import sys
+
+-_prefix = '__DNSVIZ_INSTALL_PREFIX__'
+-if (hasattr(sys, 'real_prefix') or hasattr(sys, 'base_prefix')) and \
+-        not _prefix:
+-    DNSVIZ_INSTALL_PREFIX = sys.prefix
+-else:
+-    DNSVIZ_INSTALL_PREFIX = _prefix
++DNSVIZ_INSTALL_PREFIX = "@out@"
+ DNSVIZ_SHARE_PATH = os.getenv('DNSVIZ_SHARE_PATH', os.path.join(DNSVIZ_INSTALL_PREFIX, 'share', 'dnsviz'))
+ JQUERY_PATH = __JQUERY_PATH__
+ JQUERY_UI_PATH = __JQUERY_UI_PATH__
diff --git a/pkgs/by-name/dn/dnsviz/package.nix b/pkgs/by-name/dn/dnsviz/package.nix
new file mode 100644
index 000000000000..bba786016014
--- /dev/null
+++ b/pkgs/by-name/dn/dnsviz/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "dnsviz";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "dnsviz";
+    repo = "dnsviz";
+    tag = "v${version}";
+    hash = "sha256-JlPikEvRPFhHcTyRJ2ZgmQOrrc6qzhbAO6+NtiN+Wqo=";
+  };
+
+  patches = [
+    # override DNSVIZ_INSTALL_PREFIX with $out
+    ./fix-path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace dnsviz/config.py.in \
+      --replace-fail '@out@' $out
+  '';
+
+  dependencies = with python3Packages; [
+    dnspython
+    m2crypto
+    pygraphviz
+  ];
+
+  # Tests require network connection and /etc/resolv.conf
+  doCheck = false;
+
+  pythonImportsCheck = [ "dnsviz" ];
+
+  meta = {
+    description = "Tool suite for analyzing and visualizing DNS and DNSSEC behavior";
+    mainProgram = "dnsviz";
+    longDescription = ''
+      DNSViz is a tool suite for analysis and visualization of Domain Name System (DNS) behavior,
+      including its security extensions (DNSSEC).
+
+      This tool suite powers the Web-based analysis available at https://dnsviz.net/
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jojosch ];
+  };
+}
diff --git a/pkgs/tools/networking/dnsviz/default.nix b/pkgs/tools/networking/dnsviz/default.nix
deleted file mode 100644
index bba786016014..000000000000
--- a/pkgs/tools/networking/dnsviz/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "dnsviz";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "dnsviz";
-    repo = "dnsviz";
-    tag = "v${version}";
-    hash = "sha256-JlPikEvRPFhHcTyRJ2ZgmQOrrc6qzhbAO6+NtiN+Wqo=";
-  };
-
-  patches = [
-    # override DNSVIZ_INSTALL_PREFIX with $out
-    ./fix-path.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace dnsviz/config.py.in \
-      --replace-fail '@out@' $out
-  '';
-
-  dependencies = with python3Packages; [
-    dnspython
-    m2crypto
-    pygraphviz
-  ];
-
-  # Tests require network connection and /etc/resolv.conf
-  doCheck = false;
-
-  pythonImportsCheck = [ "dnsviz" ];
-
-  meta = {
-    description = "Tool suite for analyzing and visualizing DNS and DNSSEC behavior";
-    mainProgram = "dnsviz";
-    longDescription = ''
-      DNSViz is a tool suite for analysis and visualization of Domain Name System (DNS) behavior,
-      including its security extensions (DNSSEC).
-
-      This tool suite powers the Web-based analysis available at https://dnsviz.net/
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ jojosch ];
-  };
-}
diff --git a/pkgs/tools/networking/dnsviz/fix-path.patch b/pkgs/tools/networking/dnsviz/fix-path.patch
deleted file mode 100644
index 4dc963dec71f..000000000000
--- a/pkgs/tools/networking/dnsviz/fix-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/dnsviz/config.py.in b/dnsviz/config.py.in
-index 373fde2..007f0f1 100644
---- a/dnsviz/config.py.in
-+++ b/dnsviz/config.py.in
-@@ -26,12 +26,7 @@
- import os
- import sys
-
--_prefix = '__DNSVIZ_INSTALL_PREFIX__'
--if (hasattr(sys, 'real_prefix') or hasattr(sys, 'base_prefix')) and \
--        not _prefix:
--    DNSVIZ_INSTALL_PREFIX = sys.prefix
--else:
--    DNSVIZ_INSTALL_PREFIX = _prefix
-+DNSVIZ_INSTALL_PREFIX = "@out@"
- DNSVIZ_SHARE_PATH = os.getenv('DNSVIZ_SHARE_PATH', os.path.join(DNSVIZ_INSTALL_PREFIX, 'share', 'dnsviz'))
- JQUERY_PATH = __JQUERY_PATH__
- JQUERY_UI_PATH = __JQUERY_UI_PATH__
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30a5b7482906..bc90b5e4c221 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3171,8 +3171,6 @@ with pkgs;
 
   deluge-2_x = deluge;
 
-  dnsviz = callPackage ../tools/networking/dnsviz { };
-
   diffoscopeMinimal = diffoscope.override {
     enableBloat = false;
   };
