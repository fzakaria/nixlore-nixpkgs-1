From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-pytss: migrate to by-name
Date: Wed, 23 Oct 2024 07:22:13 +0000
Message-ID: <350656.patch.5164ab55b6f0@nixpkgs.nixlore.dev>
In-Reply-To: <350656@nixpkgs.nixlore.dev>
References: <350656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350656/commits/5164ab55b6f08e82b9c045233c50df60c2e78604
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-pytss/cross.patch        |  22 ++++
 pkgs/by-name/tp/tpm2-pytss/fapi-config.patch  |  12 ++
 pkgs/by-name/tp/tpm2-pytss/package.nix        |  99 +++++++++++++++
 .../tp/tpm2-pytss/pr576-backport.patch        | 117 ++++++++++++++++++
 .../python-modules/tpm2-pytss/cross.patch     |  22 ----
 .../python-modules/tpm2-pytss/default.nix     | 101 ---------------
 .../tpm2-pytss/fapi-config.patch              |  12 --
 .../tpm2-pytss/pr576-backport.patch           | 117 ------------------
 pkgs/top-level/python-packages.nix            |   4 +-
 9 files changed, 253 insertions(+), 253 deletions(-)
 create mode 100644 pkgs/by-name/tp/tpm2-pytss/cross.patch
 create mode 100644 pkgs/by-name/tp/tpm2-pytss/fapi-config.patch
 create mode 100644 pkgs/by-name/tp/tpm2-pytss/package.nix
 create mode 100644 pkgs/by-name/tp/tpm2-pytss/pr576-backport.patch
 delete mode 100644 pkgs/development/python-modules/tpm2-pytss/cross.patch
 delete mode 100644 pkgs/development/python-modules/tpm2-pytss/default.nix
 delete mode 100644 pkgs/development/python-modules/tpm2-pytss/fapi-config.patch
 delete mode 100644 pkgs/development/python-modules/tpm2-pytss/pr576-backport.patch

diff --git a/pkgs/by-name/tp/tpm2-pytss/cross.patch b/pkgs/by-name/tp/tpm2-pytss/cross.patch
new file mode 100644
index 000000000000..8fa2956c11d0
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-pytss/cross.patch
@@ -0,0 +1,22 @@
+diff --git a/setup.py b/setup.py
+index 1b5f513..d660b9a 100644
+--- a/setup.py
++++ b/setup.py
+@@ -184,7 +184,8 @@ class type_generator(build_ext):
+                 f"unable to find tss2_tpm2_types.h in {pk['include_dirs']}"
+             )
+         pdata = preprocess_file(
+-            header_path, cpp_args=["-D__extension__=", "-D__attribute__(x)="]
++            header_path, cpp_args=["-D__extension__=", "-D__attribute__(x)="],
++            cpp_path="@crossPrefix@-cpp",
+         )
+         parser = c_parser.CParser()
+         ast = parser.parse(pdata, "tss2_tpm2_types.h")
+@@ -210,6 +211,7 @@ class type_generator(build_ext):
+                         "-D__float128=long double",
+                         "-D_FORTIFY_SOURCE=0",
+                     ],
++                    cpp_path="@crossPrefix@-cpp",
+                 )
+                 parser = c_parser.CParser()
+                 past = parser.parse(pdata, "tss2_policy.h")
diff --git a/pkgs/by-name/tp/tpm2-pytss/fapi-config.patch b/pkgs/by-name/tp/tpm2-pytss/fapi-config.patch
new file mode 100644
index 000000000000..f6245ef30467
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-pytss/fapi-config.patch
@@ -0,0 +1,12 @@
+diff --git a/src/tpm2_pytss/FAPI.py b/src/tpm2_pytss/FAPI.py
+index 916eda6..1afba3f 100644
+--- a/src/tpm2_pytss/FAPI.py
++++ b/src/tpm2_pytss/FAPI.py
+@@ -23,6 +23,7 @@ logger = logging.getLogger(__name__)
+ 
+ FAPI_CONFIG_ENV = "TSS2_FAPICONF"
+ FAPI_CONFIG_PATHS = [
++    "@TPM2_TSS@/etc/tpm2-tss/fapi-config.json",
+     "/etc/tpm2-tss/fapi-config.json",
+     "/usr/local/etc/tpm2-tss/fapi-config.json",
+ ]
diff --git a/pkgs/by-name/tp/tpm2-pytss/package.nix b/pkgs/by-name/tp/tpm2-pytss/package.nix
new file mode 100644
index 000000000000..a2adcccca5c6
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-pytss/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  substituteAll,
+  python3Packages,
+  fetchPypi,
+  pkg-config,
+  tpm2-tss,
+  tpm2-tools,
+  swtpm,
+}:
+
+let
+  isCross = (stdenv.buildPlatform != stdenv.hostPlatform);
+  inherit (python3Packages)
+    buildPythonPackage
+    pythonOlder
+    pytestCheckHook
+    setuptools-scm
+    ;
+in
+buildPythonPackage rec {
+  pname = "tpm2-pytss";
+  version = "2.2.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uPFUc0IvN39ZxyF9zRR5FlzOYt+jOTTsl2oni68unv4=";
+  };
+
+  patches =
+    [
+      # Fix hardcoded `fapi-config.json` configuration path
+      ./fapi-config.patch
+      # Backport for https://github.com/tpm2-software/tpm2-pytss/pull/576
+      # This is likely to be dropped with the next major release (>= 2.3)
+      ./pr576-backport.patch
+    ]
+    ++ lib.optionals isCross [
+      # pytss will regenerate files from headers of tpm2-tss.
+      # Those headers are fed through a compiler via pycparser. pycparser expects `cpp`
+      # to be in the path.
+      # This is put in the path via stdenv when not cross-compiling, but this is absent
+      # when cross-compiling is turned on.
+      # This patch changes the call to pycparser.preprocess_file to provide the name
+      # of the cross-compiling cpp
+      (substituteAll {
+        src = ./cross.patch;
+        crossPrefix = stdenv.hostPlatform.config;
+      })
+    ];
+
+  postPatch = ''
+    sed -i "s#@TPM2_TSS@#${tpm2-tss.out}#" src/tpm2_pytss/FAPI.py
+  '';
+
+  # Hardening has to be disabled
+  # due to pycparsing handling it poorly.
+  # See https://github.com/NixOS/nixpkgs/issues/252023
+  # for more details.
+  hardeningDisable = [ "fortify" ];
+
+  nativeBuildInputs = with python3Packages; [
+    cffi
+    python3Packages.pkgconfig # this is the Python module
+    pkg-config # this is the actual pkg-config tool
+    setuptools-scm
+  ];
+
+  buildInputs = [ tpm2-tss ];
+
+  propagatedBuildInputs = with python3Packages; [
+    cffi
+    asn1crypto
+    cryptography
+    pyyaml
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    tpm2-tools
+    swtpm
+  ];
+
+  pythonImportsCheck = [ "tpm2_pytss" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tpm2-software/tpm2-pytss";
+    changelog = "https://github.com/tpm2-software/tpm2-pytss/blob/${version}/CHANGELOG.md";
+    description = "TPM2 TSS Python bindings for Enhanced System API (ESYS)";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ baloo ];
+  };
+}
diff --git a/pkgs/by-name/tp/tpm2-pytss/pr576-backport.patch b/pkgs/by-name/tp/tpm2-pytss/pr576-backport.patch
new file mode 100644
index 000000000000..ee04701f3931
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-pytss/pr576-backport.patch
@@ -0,0 +1,117 @@
+Backport for https://github.com/tpm2-software/tpm2-pytss/pull/576 on 2.2.1
+
+diff --git a/scripts/prepare_headers.py b/scripts/prepare_headers.py
+index 6ca9b64..a7529b3 100644
+--- a/scripts/prepare_headers.py
++++ b/scripts/prepare_headers.py
+@@ -32,6 +32,7 @@ def remove_common_guards(s):
+ 
+     # Restructure #defines with ...
+     s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\) \(.*?\)\)", "\g<1>...", s)
++    s = re.sub("(#define [A-Za-z0-9_]+) +\(\(\(.*?\) .*\)", "\g<1>...", s)
+     s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\).*?\) ", "\g<1>...", s)
+     s = re.sub(
+         "(#define [A-Za-z0-9_]+) .*\n.*?.*\)\)", "\g<1>...", s, flags=re.MULTILINE
+diff --git a/src/tpm2_pytss/internal/crypto.py b/src/tpm2_pytss/internal/crypto.py
+index 42030c5..f9d8c34 100644
+--- a/src/tpm2_pytss/internal/crypto.py
++++ b/src/tpm2_pytss/internal/crypto.py
+@@ -25,6 +25,7 @@ from cryptography.hazmat.backends import default_backend
+ from cryptography.exceptions import UnsupportedAlgorithm, InvalidSignature
+ from typing import Tuple, Type, Any
+ import secrets
++import inspect
+ import sys
+ 
+ _curvetable = (
+diff --git a/test/test_encoding.py b/test/test_encoding.py
+index 1f58562..8cf4b51 100644
+--- a/test/test_encoding.py
++++ b/test/test_encoding.py
+@@ -1406,7 +1406,7 @@ class ToolsTest(TSS2_BaseTest):
+     def test_tools_decode_tpm2b_name(self):
+         if not self.has_tools:
+             self.skipTest("tools not in path")
+-        key = ec.generate_private_key(ec.SECP256R1).public_key()
++        key = ec.generate_private_key(ec.SECP256R1()).public_key()
+         kb = key.public_bytes(
+             serialization.Encoding.PEM, serialization.PublicFormat.SubjectPublicKeyInfo
+         )
+diff --git a/test/test_fapi.py b/test/test_fapi.py
+index f702fc9..6b77c66 100644
+--- a/test/test_fapi.py
++++ b/test/test_fapi.py
+@@ -13,7 +13,7 @@ from cryptography.hazmat.primitives.asymmetric.padding import PSS
+ 
+ from tpm2_pytss import *
+ 
+-from tpm2_pytss.internal.utils import is_bug_fixed, _lib_version_atleast
++from tpm2_pytss.internal.utils import is_bug_fixed
+ 
+ from .TSS2_BaseTest import TpmSimulator
+ from tpm2_pytss.TSS2_Exception import TSS2_Exception
+@@ -614,8 +614,7 @@ class Common:
+         self.fapi.sign(key_path, b"\x22" * 32)
+ 
+     @pytest.mark.skipif(
+-        _lib_version_atleast("tss2-fapi", "4.0.1-170")
+-        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
++        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
+         reason="tpm2-tss bug, see #2084",
+     )
+     def test_write_authorize_nv(self, esys):
+@@ -662,8 +661,7 @@ class Common:
+             self.fapi.quote(path=key_path, pcrs=[7, 9])
+ 
+     @pytest.mark.skipif(
+-        _lib_version_atleast("tss2-fapi", "4.0.1-170")
+-        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
++        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
+         reason="tpm2-tss bug, see #2084",
+     )
+     def test_authorize_policy(self, sign_key):
+@@ -728,9 +726,7 @@ class Common:
+             self.fapi.quote(path=key_path, pcrs=[7, 9])
+ 
+     @pytest.mark.skipif(
+-        _lib_version_atleast("tss2-fapi", "4.0.1-170")
+-        or not is_bug_fixed(fixed_in="3.2"),
+-        reason="tpm2-tss bug, see #2080",
++        not is_bug_fixed(fixed_in="3.2"), reason="tpm2-tss bug, see #2080"
+     )
+     def test_policy_signed(self, cryptography_key):
+         # create external signing key used by the signing authority external to the TPM
+@@ -792,10 +788,6 @@ class Common:
+         with pytest.raises(TSS2_Exception):
+             self.fapi.sign(path=key_path, digest=b"\x11" * 32)
+ 
+-    @pytest.mark.skipif(
+-        _lib_version_atleast("tss2-fapi", "4.0.1-170"),
+-        reason="issue on master branch.",
+-    )
+     def test_policy_branched(self):
+         pcr_index = 15
+         pcr_data = b"ABCDEF"
+@@ -913,8 +905,7 @@ class Common:
+         self.fapi.delete(path=nv_path)
+ 
+     @pytest.mark.skipif(
+-        _lib_version_atleast("tss2-fapi", "4.0.1-170")
+-        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
++        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
+         reason="tpm2-tss bug, see #2089",
+     )
+     def test_policy_action(self):
+diff --git a/test/test_policy.py b/test/test_policy.py
+index f18aa8a..5f56e21 100644
+--- a/test/test_policy.py
++++ b/test/test_policy.py
+@@ -47,7 +47,7 @@ class TestPolicy(TSS2_EsapiTest):
+         super().setUp()
+         self._has_secp192r1 = True
+         try:
+-            ec.generate_private_key(ec.SECP192R1)
++            ec.generate_private_key(ec.SECP192R1())
+         except Exception:
+             self._has_secp192r1 = False
+ 
diff --git a/pkgs/development/python-modules/tpm2-pytss/cross.patch b/pkgs/development/python-modules/tpm2-pytss/cross.patch
deleted file mode 100644
index 8fa2956c11d0..000000000000
--- a/pkgs/development/python-modules/tpm2-pytss/cross.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 1b5f513..d660b9a 100644
---- a/setup.py
-+++ b/setup.py
-@@ -184,7 +184,8 @@ class type_generator(build_ext):
-                 f"unable to find tss2_tpm2_types.h in {pk['include_dirs']}"
-             )
-         pdata = preprocess_file(
--            header_path, cpp_args=["-D__extension__=", "-D__attribute__(x)="]
-+            header_path, cpp_args=["-D__extension__=", "-D__attribute__(x)="],
-+            cpp_path="@crossPrefix@-cpp",
-         )
-         parser = c_parser.CParser()
-         ast = parser.parse(pdata, "tss2_tpm2_types.h")
-@@ -210,6 +211,7 @@ class type_generator(build_ext):
-                         "-D__float128=long double",
-                         "-D_FORTIFY_SOURCE=0",
-                     ],
-+                    cpp_path="@crossPrefix@-cpp",
-                 )
-                 parser = c_parser.CParser()
-                 past = parser.parse(pdata, "tss2_policy.h")
diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
deleted file mode 100644
index 44e1b68a257c..000000000000
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  substituteAll,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  asn1crypto,
-  cffi,
-  cryptography,
-  pkgconfig, # see nativeBuildInputs
-  pkg-config, # see nativeBuildInputs
-  pytestCheckHook,
-  pyyaml,
-  setuptools-scm,
-  tpm2-tss,
-  tpm2-tools,
-  swtpm,
-}:
-
-let
-  isCross = (stdenv.buildPlatform != stdenv.hostPlatform);
-in
-buildPythonPackage rec {
-  pname = "tpm2-pytss";
-  version = "2.2.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-uPFUc0IvN39ZxyF9zRR5FlzOYt+jOTTsl2oni68unv4=";
-  };
-
-  patches =
-    [
-      # Fix hardcoded `fapi-config.json` configuration path
-      ./fapi-config.patch
-      # Backport for https://github.com/tpm2-software/tpm2-pytss/pull/576
-      # This is likely to be dropped with the next major release (>= 2.3)
-      ./pr576-backport.patch
-    ]
-    ++ lib.optionals isCross [
-      # pytss will regenerate files from headers of tpm2-tss.
-      # Those headers are fed through a compiler via pycparser. pycparser expects `cpp`
-      # to be in the path.
-      # This is put in the path via stdenv when not cross-compiling, but this is absent
-      # when cross-compiling is turned on.
-      # This patch changes the call to pycparser.preprocess_file to provide the name
-      # of the cross-compiling cpp
-      (substituteAll {
-        src = ./cross.patch;
-        crossPrefix = stdenv.hostPlatform.config;
-      })
-    ];
-
-  postPatch = ''
-    sed -i "s#@TPM2_TSS@#${tpm2-tss.out}#" src/tpm2_pytss/FAPI.py
-  '';
-
-  # Hardening has to be disabled
-  # due to pycparsing handling it poorly.
-  # See https://github.com/NixOS/nixpkgs/issues/252023
-  # for more details.
-  hardeningDisable = [ "fortify" ];
-
-  nativeBuildInputs = [
-    cffi
-    pkgconfig # this is the Python module
-    pkg-config # this is the actual pkg-config tool
-    setuptools-scm
-  ];
-
-  buildInputs = [ tpm2-tss ];
-
-  propagatedBuildInputs = [
-    cffi
-    asn1crypto
-    cryptography
-    pyyaml
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    tpm2-tools
-    swtpm
-  ];
-
-  pythonImportsCheck = [ "tpm2_pytss" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/tpm2-software/tpm2-pytss";
-    changelog = "https://github.com/tpm2-software/tpm2-pytss/blob/${version}/CHANGELOG.md";
-    description = "TPM2 TSS Python bindings for Enhanced System API (ESYS)";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ baloo ];
-  };
-}
diff --git a/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch b/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch
deleted file mode 100644
index f6245ef30467..000000000000
--- a/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/tpm2_pytss/FAPI.py b/src/tpm2_pytss/FAPI.py
-index 916eda6..1afba3f 100644
---- a/src/tpm2_pytss/FAPI.py
-+++ b/src/tpm2_pytss/FAPI.py
-@@ -23,6 +23,7 @@ logger = logging.getLogger(__name__)
- 
- FAPI_CONFIG_ENV = "TSS2_FAPICONF"
- FAPI_CONFIG_PATHS = [
-+    "@TPM2_TSS@/etc/tpm2-tss/fapi-config.json",
-     "/etc/tpm2-tss/fapi-config.json",
-     "/usr/local/etc/tpm2-tss/fapi-config.json",
- ]
diff --git a/pkgs/development/python-modules/tpm2-pytss/pr576-backport.patch b/pkgs/development/python-modules/tpm2-pytss/pr576-backport.patch
deleted file mode 100644
index ee04701f3931..000000000000
--- a/pkgs/development/python-modules/tpm2-pytss/pr576-backport.patch
+++ /dev/null
@@ -1,117 +0,0 @@
-Backport for https://github.com/tpm2-software/tpm2-pytss/pull/576 on 2.2.1
-
-diff --git a/scripts/prepare_headers.py b/scripts/prepare_headers.py
-index 6ca9b64..a7529b3 100644
---- a/scripts/prepare_headers.py
-+++ b/scripts/prepare_headers.py
-@@ -32,6 +32,7 @@ def remove_common_guards(s):
- 
-     # Restructure #defines with ...
-     s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\) \(.*?\)\)", "\g<1>...", s)
-+    s = re.sub("(#define [A-Za-z0-9_]+) +\(\(\(.*?\) .*\)", "\g<1>...", s)
-     s = re.sub("(#define [A-Za-z0-9_]+) +\(\(.*?\).*?\) ", "\g<1>...", s)
-     s = re.sub(
-         "(#define [A-Za-z0-9_]+) .*\n.*?.*\)\)", "\g<1>...", s, flags=re.MULTILINE
-diff --git a/src/tpm2_pytss/internal/crypto.py b/src/tpm2_pytss/internal/crypto.py
-index 42030c5..f9d8c34 100644
---- a/src/tpm2_pytss/internal/crypto.py
-+++ b/src/tpm2_pytss/internal/crypto.py
-@@ -25,6 +25,7 @@ from cryptography.hazmat.backends import default_backend
- from cryptography.exceptions import UnsupportedAlgorithm, InvalidSignature
- from typing import Tuple, Type, Any
- import secrets
-+import inspect
- import sys
- 
- _curvetable = (
-diff --git a/test/test_encoding.py b/test/test_encoding.py
-index 1f58562..8cf4b51 100644
---- a/test/test_encoding.py
-+++ b/test/test_encoding.py
-@@ -1406,7 +1406,7 @@ class ToolsTest(TSS2_BaseTest):
-     def test_tools_decode_tpm2b_name(self):
-         if not self.has_tools:
-             self.skipTest("tools not in path")
--        key = ec.generate_private_key(ec.SECP256R1).public_key()
-+        key = ec.generate_private_key(ec.SECP256R1()).public_key()
-         kb = key.public_bytes(
-             serialization.Encoding.PEM, serialization.PublicFormat.SubjectPublicKeyInfo
-         )
-diff --git a/test/test_fapi.py b/test/test_fapi.py
-index f702fc9..6b77c66 100644
---- a/test/test_fapi.py
-+++ b/test/test_fapi.py
-@@ -13,7 +13,7 @@ from cryptography.hazmat.primitives.asymmetric.padding import PSS
- 
- from tpm2_pytss import *
- 
--from tpm2_pytss.internal.utils import is_bug_fixed, _lib_version_atleast
-+from tpm2_pytss.internal.utils import is_bug_fixed
- 
- from .TSS2_BaseTest import TpmSimulator
- from tpm2_pytss.TSS2_Exception import TSS2_Exception
-@@ -614,8 +614,7 @@ class Common:
-         self.fapi.sign(key_path, b"\x22" * 32)
- 
-     @pytest.mark.skipif(
--        _lib_version_atleast("tss2-fapi", "4.0.1-170")
--        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-+        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-         reason="tpm2-tss bug, see #2084",
-     )
-     def test_write_authorize_nv(self, esys):
-@@ -662,8 +661,7 @@ class Common:
-             self.fapi.quote(path=key_path, pcrs=[7, 9])
- 
-     @pytest.mark.skipif(
--        _lib_version_atleast("tss2-fapi", "4.0.1-170")
--        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-+        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-         reason="tpm2-tss bug, see #2084",
-     )
-     def test_authorize_policy(self, sign_key):
-@@ -728,9 +726,7 @@ class Common:
-             self.fapi.quote(path=key_path, pcrs=[7, 9])
- 
-     @pytest.mark.skipif(
--        _lib_version_atleast("tss2-fapi", "4.0.1-170")
--        or not is_bug_fixed(fixed_in="3.2"),
--        reason="tpm2-tss bug, see #2080",
-+        not is_bug_fixed(fixed_in="3.2"), reason="tpm2-tss bug, see #2080"
-     )
-     def test_policy_signed(self, cryptography_key):
-         # create external signing key used by the signing authority external to the TPM
-@@ -792,10 +788,6 @@ class Common:
-         with pytest.raises(TSS2_Exception):
-             self.fapi.sign(path=key_path, digest=b"\x11" * 32)
- 
--    @pytest.mark.skipif(
--        _lib_version_atleast("tss2-fapi", "4.0.1-170"),
--        reason="issue on master branch.",
--    )
-     def test_policy_branched(self):
-         pcr_index = 15
-         pcr_data = b"ABCDEF"
-@@ -913,8 +905,7 @@ class Common:
-         self.fapi.delete(path=nv_path)
- 
-     @pytest.mark.skipif(
--        _lib_version_atleast("tss2-fapi", "4.0.1-170")
--        or not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-+        not is_bug_fixed(fixed_in="3.2", backports=["2.4.7", "3.0.5", "3.1.1"]),
-         reason="tpm2-tss bug, see #2089",
-     )
-     def test_policy_action(self):
-diff --git a/test/test_policy.py b/test/test_policy.py
-index f18aa8a..5f56e21 100644
---- a/test/test_policy.py
-+++ b/test/test_policy.py
-@@ -47,7 +47,7 @@ class TestPolicy(TSS2_EsapiTest):
-         super().setUp()
-         self._has_secp192r1 = True
-         try:
--            ec.generate_private_key(ec.SECP192R1)
-+            ec.generate_private_key(ec.SECP192R1())
-         except Exception:
-             self._has_secp192r1 = False
- 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1222a3ddb722..7d4b4f751509 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15849,7 +15849,9 @@ self: super: with self; {
 
   tplink-omada-client = callPackage ../development/python-modules/tplink-omada-client { };
 
-  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss { };
+  tpm2-pytss = toPythonModule (pkgs.tpm2-pytss.override {
+    python3Packages = self;
+  });
 
   tqdm = callPackage ../development/python-modules/tqdm { };
 
