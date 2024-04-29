From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/45] python3Packages.plaso: init at 20240308
Date: Mon, 29 Apr 2024 13:00:04 +0000
Message-ID: <307751.patch.a518316669b1@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/a518316669b18d3e23e69f3111c76847791a7c3f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plaso/default.nix          | 176 ++++++++++++++++++
 .../plaso/no-xattr-dependency.patch           |  23 +++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 201 insertions(+)
 create mode 100644 pkgs/development/python-modules/plaso/default.nix
 create mode 100644 pkgs/development/python-modules/plaso/no-xattr-dependency.patch

diff --git a/pkgs/development/python-modules/plaso/default.nix b/pkgs/development/python-modules/plaso/default.nix
new file mode 100644
index 000000000000..7c42d8798fe9
--- /dev/null
+++ b/pkgs/development/python-modules/plaso/default.nix
@@ -0,0 +1,176 @@
+{
+  lib,
+  acstore,
+  artifacts,
+  attr,
+  bencode-py,
+  buildPythonPackage,
+  certifi,
+  cffi,
+  defusedxml,
+  dfdatetime,
+  dfvfs,
+  dfwinreg,
+  fetchPypi,
+  flor,
+  future,
+  libbde-python,
+  libcaes-python,
+  libcreg-python,
+  libesedb-python,
+  libevt-python,
+  libevtx-python,
+  libewf-python,
+  libfcrypto-python,
+  libfsapfs-python,
+  libfsext-python,
+  libfsfat-python,
+  libfshfs-python,
+  libfsntfs-python,
+  libfsxfs-python,
+  libfvde-python,
+  libfwnt-python,
+  libfwsi-python,
+  liblnk-python,
+  libluksde-python,
+  libmodi-python,
+  libmsiecf-python,
+  libolecf-python,
+  libphdi-python,
+  libqcow-python,
+  libregf-python,
+  libscca-python,
+  libsigscan-python,
+  libsmdev-python,
+  libsmraw-python,
+  libvhdi-python,
+  libvmdk-python,
+  libvsgpt-python,
+  libvshadow-python,
+  libvslvm-python,
+  lz4,
+  opensearch-py,
+  pefile,
+  pip,
+  psutil,
+  pyparsing,
+  python-dateutil,
+  pythonOlder,
+  pytsk3,
+  pytz,
+  pyxattr,
+  pyyaml,
+  pyzmq,
+  redis,
+  requests,
+  setuptools,
+  six,
+  stdenv,
+  xlsxwriter,
+  yara-python,
+  zstd,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "plaso";
+  version = "20240308";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pRYppmsIRBJHlPipM7cLpvWqLNJ5QiX9+/thI83/Gvc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    acstore
+    artifacts
+    bencode-py
+    certifi
+    cffi
+    defusedxml
+    dfdatetime
+    dfvfs
+    dfwinreg
+    flor
+    future
+    libbde-python
+    libcaes-python
+    libcreg-python
+    libesedb-python
+    libevt-python
+    libevtx-python
+    libewf-python
+    libfcrypto-python
+    libfsapfs-python
+    libfsext-python
+    libfsfat-python
+    libfshfs-python
+    libfsntfs-python
+    libfsxfs-python
+    libfvde-python
+    libfwnt-python
+    libfwsi-python
+    liblnk-python
+    libluksde-python
+    libmodi-python
+    libmsiecf-python
+    libolecf-python
+    libphdi-python
+    libqcow-python
+    libregf-python
+    libscca-python
+    libsigscan-python
+    libsmdev-python
+    libsmraw-python
+    libvhdi-python
+    libvmdk-python
+    libvsgpt-python
+    libvshadow-python
+    libvslvm-python
+    lz4
+    opensearch-py
+    pefile
+    pip
+    psutil
+    pyparsing
+    python-dateutil
+    pytsk3
+    pytz
+    # This is required to support the darwin architecture for pyxattr
+    (pyxattr.overrideAttrs (old: rec {
+      buildInputs = lib.optional stdenv.isLinux attr;
+      meta.platforms = old.meta.platforms ++ [
+        "aarch64-darwin"
+        "x86_64-darwin"
+      ];
+      hardeningDisable = lib.optional stdenv.isDarwin "strictoverflow";
+    }))
+    pyyaml
+    pyzmq
+    redis
+    requests
+    six
+    xlsxwriter
+    yara-python
+    zstd
+  ];
+
+  disabled = pythonOlder "3.8";
+
+  # This is required only as the build process incorrectly assumes xattr
+  # is not installed, despite it being included in dependencies.
+  patches = [ ./no-xattr-dependency.patch ];
+
+  pythonImportsCheck = [ "plaso" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/log2timeline/plaso/releases/tag/${version}";
+    description = "Plaso (Plaso Langar Að Safna Öllu), or super timeline all the things, is a Python-based engine used by several tools for automatic creation of timelines. Plaso default behavior is to create super timelines but it also supports creating more targeted timelines.";
+    downloadPage = "https://github.com/log2timeline/plaso/releases";
+    homepage = "https://github.com/log2timeline/plaso";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/development/python-modules/plaso/no-xattr-dependency.patch b/pkgs/development/python-modules/plaso/no-xattr-dependency.patch
new file mode 100644
index 000000000000..23a9981cbb6a
--- /dev/null
+++ b/pkgs/development/python-modules/plaso/no-xattr-dependency.patch
@@ -0,0 +1,23 @@
+From ffb105bd4838e2480fa24beb65d81a75d49393a8 Mon Sep 17 00:00:00 2001
+From: jayrovacsek <jay@rovacsek.com>
+Date: Sat, 6 Apr 2024 07:40:54 +1100
+Subject: [PATCH] no xattr dependency
+
+---
+ requirements.txt | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/requirements.txt b/requirements.txt
+index 7b55e74..534843d 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -59,6 +59,5 @@ pyzmq >= 2.1.11
+ redis >= 3.4
+ requests >= 2.18.0
+ six >= 1.1.0
+-xattr >= 0.7.2 ; platform_system != "Windows"
+ yara-python >= 3.4.0
+ zstd >= 1.3.0.2
+-- 
+2.43.2
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9724d918b3..1c10e7f53345 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9920,6 +9920,8 @@ self: super: with self; {
 
   pkuseg = callPackage ../development/python-modules/pkuseg { };
 
+  plaso = callPackage ../development/python-modules/plaso { };
+
   playwright = callPackage ../development/python-modules/playwright { };
 
   playwright-stealth = callPackage ../development/python-modules/playwright-stealth { };
