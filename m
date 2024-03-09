From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntlmlib: init at 0.72
Date: Sat, 09 Mar 2024 22:09:31 +0000
Message-ID: <294582.patch.2ec4cd4c7781@nixpkgs.nixlore.dev>
In-Reply-To: <294582@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582/commits/2ec4cd4c778147e335dcf5ee3d9a4deb8638b980
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ntlmlib/default.nix        | 32 +++++++++++++++++++
 .../ntlmlib/remove-ordereddict.patch          | 29 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/ntlmlib/default.nix
 create mode 100644 pkgs/development/python-modules/ntlmlib/remove-ordereddict.patch

diff --git a/pkgs/development/python-modules/ntlmlib/default.nix b/pkgs/development/python-modules/ntlmlib/default.nix
new file mode 100644
index 000000000000..4edf294cbebe
--- /dev/null
+++ b/pkgs/development/python-modules/ntlmlib/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  # deps
+  cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "ntlmlib";
+  version = "0.72";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-azZQJ+w82vCUIaZ5pbKzl6i0H4rd6NzYi4DmlajS6cI=";
+  };
+
+  patches = [
+    ./remove-ordereddict.patch
+  ];
+
+  propagatedBuildInputs = [
+    cryptography
+  ];
+
+  meta = {
+    description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/ianclegg/ntlmlib/";
+  };
+}
diff --git a/pkgs/development/python-modules/ntlmlib/remove-ordereddict.patch b/pkgs/development/python-modules/ntlmlib/remove-ordereddict.patch
new file mode 100644
index 000000000000..1c362e639cde
--- /dev/null
+++ b/pkgs/development/python-modules/ntlmlib/remove-ordereddict.patch
@@ -0,0 +1,29 @@
+diff --git a/ntlmlib/messages.py b/ntlmlib/messages.py
+index bda5dde..3b086ba 100644
+--- a/ntlmlib/messages.py
++++ b/ntlmlib/messages.py
+@@ -18,11 +18,7 @@ import struct
+ from ntlmlib.structure import Structure
+ from ntlmlib.constants import NegotiateFlag
+ 
+-try:
+-    from collections import OrderedDict
+-except ImportError:
+-    from ordereddict import OrderedDict
+-
++from collections import OrderedDict
+ 
+ class Message(object):
+     def dump_flags(self):
+diff --git a/setup.py b/setup.py
+index 15f934a..c2d0751 100644
+--- a/setup.py
++++ b/setup.py
+@@ -27,7 +27,6 @@ except ImportError:
+ 
+ requires = [
+     "cryptography",
+-    "ordereddict",
+ ]
+ 
+ setup(
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b90813500e44..0ecc9f651372 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8666,6 +8666,8 @@ self: super: with self; {
 
   ntc-templates = callPackage ../development/python-modules/ntc-templates { };
 
+  ntlmlib = callPackage ../development/python-modules/ntlmlib { };
+
   ntplib = callPackage ../development/python-modules/ntplib { };
 
   nuitka = callPackage ../development/python-modules/nuitka { };
