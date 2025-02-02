From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pretix.plugins: migrate to auto-calling
Date: Sun, 02 Feb 2025 01:31:15 +0000
Message-ID: <378701.patch.d14cc4ae043f@nixpkgs.nixlore.dev>
In-Reply-To: <378701@nixpkgs.nixlore.dev>
References: <378701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378701/commits/d14cc4ae043f3bcaafb9f9a867c4d9f5ec3f3dd5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix            |  3 +-
 pkgs/by-name/pr/pretix/plugins/default.nix    | 18 ------
 pkgs/by-name/pr/pretix/plugins/mollie.nix     | 36 -----------
 .../pr/pretix/plugins/mollie/package.nix      | 36 +++++++++++
 pkgs/by-name/pr/pretix/plugins/pages.nix      | 38 ------------
 .../pr/pretix/plugins/pages/package.nix       | 38 ++++++++++++
 .../pr/pretix/plugins/passbook-openssl.patch  | 33 ----------
 pkgs/by-name/pr/pretix/plugins/passbook.nix   | 60 -------------------
 .../pr/pretix/plugins/passbook/openssl.patch  | 33 ++++++++++
 .../pr/pretix/plugins/passbook/package.nix    | 60 +++++++++++++++++++
 .../pr/pretix/plugins/reluctant-stripe.nix    | 38 ------------
 .../plugins/reluctant-stripe/package.nix      | 38 ++++++++++++
 .../pr/pretix/plugins/stretchgoals.nix        | 38 ------------
 .../pretix/plugins/stretchgoals/package.nix   | 38 ++++++++++++
 pkgs/by-name/pr/pretix/plugins/zugferd.nix    | 53 ----------------
 .../pr/pretix/plugins/zugferd/package.nix     | 53 ++++++++++++++++
 16 files changed, 298 insertions(+), 315 deletions(-)
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/default.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/mollie.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/mollie/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/pages.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/pages/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/passbook-openssl.patch
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/passbook.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/passbook/openssl.patch
 create mode 100644 pkgs/by-name/pr/pretix/plugins/passbook/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/reluctant-stripe.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/reluctant-stripe/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/stretchgoals.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/zugferd.nix
 create mode 100644 pkgs/by-name/pr/pretix/plugins/zugferd/package.nix

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 95aa85019412..310ffdc66674 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -266,8 +266,9 @@ python.pkgs.buildPythonApplication rec {
       python
       ;
     plugins = lib.recurseIntoAttrs (
-      python.pkgs.callPackage ./plugins {
+      lib.packagesFromDirectoryRecursive {
         inherit (python.pkgs) callPackage;
+        directory = ./plugins;
       }
     );
     tests = {
diff --git a/pkgs/by-name/pr/pretix/plugins/default.nix b/pkgs/by-name/pr/pretix/plugins/default.nix
deleted file mode 100644
index 12c9b6fa02bf..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  callPackage,
-  ...
-}:
-
-{
-  mollie = callPackage ./mollie.nix { };
-
-  pages = callPackage ./pages.nix { };
-
-  passbook = callPackage ./passbook.nix { };
-
-  reluctant-stripe = callPackage ./reluctant-stripe.nix { };
-
-  stretchgoals = callPackage ./stretchgoals.nix { };
-
-  zugferd = callPackage ./zugferd.nix { };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/mollie.nix b/pkgs/by-name/pr/pretix/plugins/mollie.nix
deleted file mode 100644
index e843a85c9329..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/mollie.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pretix-mollie";
-  version = "2.2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pretix";
-    repo = "pretix-mollie";
-    tag = "v${version}";
-    hash = "sha256-yc4t+XtHk7u3KcfeS+0CSTrBJ6e6SyLRpaQBHAKYVvo=";
-  };
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "pretix_mollie"
-  ];
-
-  meta = {
-    description = "Mollie payments for pretix";
-    homepage = "https://github.com/pretix/pretix-mollie";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/mollie/package.nix b/pkgs/by-name/pr/pretix/plugins/mollie/package.nix
new file mode 100644
index 000000000000..e843a85c9329
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/mollie/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-mollie";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-mollie";
+    tag = "v${version}";
+    hash = "sha256-yc4t+XtHk7u3KcfeS+0CSTrBJ6e6SyLRpaQBHAKYVvo=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pretix_mollie"
+  ];
+
+  meta = {
+    description = "Mollie payments for pretix";
+    homepage = "https://github.com/pretix/pretix-mollie";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/pages.nix b/pkgs/by-name/pr/pretix/plugins/pages.nix
deleted file mode 100644
index 3e7b5eb314e7..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/pages.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pretix-pages";
-  version = "1.6.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pretix";
-    repo = "pretix-pages";
-    rev = "v${version}";
-    hash = "sha256-ZM38zHlFB5013PvoJwm7YC5/wHg2GZWmrhvreXuqNc8=";
-  };
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [
-    "pretix_pages"
-  ];
-
-  meta = with lib; {
-    description = "Plugin to add static pages to your pretix event";
-    homepage = "https://github.com/pretix/pretix-pages";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/pages/package.nix b/pkgs/by-name/pr/pretix/plugins/pages/package.nix
new file mode 100644
index 000000000000..3e7b5eb314e7
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/pages/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-pages";
+  version = "1.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-pages";
+    rev = "v${version}";
+    hash = "sha256-ZM38zHlFB5013PvoJwm7YC5/wHg2GZWmrhvreXuqNc8=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_pages"
+  ];
+
+  meta = with lib; {
+    description = "Plugin to add static pages to your pretix event";
+    homepage = "https://github.com/pretix/pretix-pages";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/passbook-openssl.patch b/pkgs/by-name/pr/pretix/plugins/passbook-openssl.patch
deleted file mode 100644
index 44c0d56886af..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/passbook-openssl.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/pretix_passbook/apps.py b/pretix_passbook/apps.py
-index e34eee1..a7ad382 100644
---- a/pretix_passbook/apps.py
-+++ b/pretix_passbook/apps.py
-@@ -22,15 +22,6 @@ class PassbookApp(AppConfig):
-     def ready(self):
-         from . import signals  # NOQA
- 
--    @cached_property
--    def compatibility_errors(self):
--        import shutil
--
--        errs = []
--        if not shutil.which("openssl"):
--            errs.append("The OpenSSL binary is not installed or not in the PATH.")
--        return errs
--
-     @cached_property
-     def compatibility_warnings(self):
-         errs = []
-diff --git a/pretix_passbook/forms.py b/pretix_passbook/forms.py
-index 2a38604..aec38de 100644
---- a/pretix_passbook/forms.py
-+++ b/pretix_passbook/forms.py
-@@ -41,7 +41,7 @@ class CertificateFileField(forms.FileField):
-                 return SimpleUploadedFile("cert.pem", content, "text/plain")
- 
-             openssl_cmd = [
--                "openssl",
-+                "@openssl@",
-                 "x509",
-                 "-inform",
-                 "DER",
diff --git a/pkgs/by-name/pr/pretix/plugins/passbook.nix b/pkgs/by-name/pr/pretix/plugins/passbook.nix
deleted file mode 100644
index d5ca08315f18..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/passbook.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  substituteAll,
-
-  # build-system
-  pretix-plugin-build,
-  setuptools,
-
-  # runtime
-  openssl,
-
-  # dependencies
-  googlemaps,
-  wallet-py3k,
-}:
-
-buildPythonPackage rec {
-  pname = "pretix-passbook";
-  version = "1.13.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pretix";
-    repo = "pretix-passbook";
-    rev = "v${version}";
-    hash = "sha256-rdX93AFoLLsA44a9sSgcQrCJiOlhe3j5WTBO+MHZ/X8=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./passbook-openssl.patch;
-      openssl = lib.getExe openssl;
-    })
-  ];
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  dependencies = [
-    googlemaps
-    wallet-py3k
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [
-    "pretix_passbook"
-  ];
-
-  meta = with lib; {
-    description = "Support for Apple Wallet/Passbook files in pretix";
-    homepage = "https://github.com/pretix/pretix-passbook";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/passbook/openssl.patch b/pkgs/by-name/pr/pretix/plugins/passbook/openssl.patch
new file mode 100644
index 000000000000..44c0d56886af
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/passbook/openssl.patch
@@ -0,0 +1,33 @@
+diff --git a/pretix_passbook/apps.py b/pretix_passbook/apps.py
+index e34eee1..a7ad382 100644
+--- a/pretix_passbook/apps.py
++++ b/pretix_passbook/apps.py
+@@ -22,15 +22,6 @@ class PassbookApp(AppConfig):
+     def ready(self):
+         from . import signals  # NOQA
+ 
+-    @cached_property
+-    def compatibility_errors(self):
+-        import shutil
+-
+-        errs = []
+-        if not shutil.which("openssl"):
+-            errs.append("The OpenSSL binary is not installed or not in the PATH.")
+-        return errs
+-
+     @cached_property
+     def compatibility_warnings(self):
+         errs = []
+diff --git a/pretix_passbook/forms.py b/pretix_passbook/forms.py
+index 2a38604..aec38de 100644
+--- a/pretix_passbook/forms.py
++++ b/pretix_passbook/forms.py
+@@ -41,7 +41,7 @@ class CertificateFileField(forms.FileField):
+                 return SimpleUploadedFile("cert.pem", content, "text/plain")
+ 
+             openssl_cmd = [
+-                "openssl",
++                "@openssl@",
+                 "x509",
+                 "-inform",
+                 "DER",
diff --git a/pkgs/by-name/pr/pretix/plugins/passbook/package.nix b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
new file mode 100644
index 000000000000..ad0ae3febf62
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  substituteAll,
+
+  # build-system
+  pretix-plugin-build,
+  setuptools,
+
+  # runtime
+  openssl,
+
+  # dependencies
+  googlemaps,
+  wallet-py3k,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-passbook";
+  version = "1.13.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-passbook";
+    rev = "v${version}";
+    hash = "sha256-rdX93AFoLLsA44a9sSgcQrCJiOlhe3j5WTBO+MHZ/X8=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./openssl.patch;
+      openssl = lib.getExe openssl;
+    })
+  ];
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  dependencies = [
+    googlemaps
+    wallet-py3k
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_passbook"
+  ];
+
+  meta = with lib; {
+    description = "Support for Apple Wallet/Passbook files in pretix";
+    homepage = "https://github.com/pretix/pretix-passbook";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/reluctant-stripe.nix b/pkgs/by-name/pr/pretix/plugins/reluctant-stripe.nix
deleted file mode 100644
index e61497499488..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/reluctant-stripe.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "pretix-reluctant-stripe";
-  version = "unstable-2023-08-03";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "metarheinmain";
-    repo = "pretix-reluctant-stripe";
-    rev = "ae2d770442553e5fc00815ff4521a8fd2c113fd9";
-    hash = "sha256-bw9aDMxl4/uar5KHjj+wwkYkaGMRxHWY/c1N75bxu0o=";
-  };
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [
-    "pretix_reluctant_stripe"
-  ];
-
-  meta = with lib; {
-    description = "Nudge users to not use Stripe as a payment provider";
-    homepage = "https://github.com/metarheinmain/pretix-reluctant-stripe";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/reluctant-stripe/package.nix b/pkgs/by-name/pr/pretix/plugins/reluctant-stripe/package.nix
new file mode 100644
index 000000000000..e61497499488
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/reluctant-stripe/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "pretix-reluctant-stripe";
+  version = "unstable-2023-08-03";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "metarheinmain";
+    repo = "pretix-reluctant-stripe";
+    rev = "ae2d770442553e5fc00815ff4521a8fd2c113fd9";
+    hash = "sha256-bw9aDMxl4/uar5KHjj+wwkYkaGMRxHWY/c1N75bxu0o=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_reluctant_stripe"
+  ];
+
+  meta = with lib; {
+    description = "Nudge users to not use Stripe as a payment provider";
+    homepage = "https://github.com/metarheinmain/pretix-reluctant-stripe";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/stretchgoals.nix b/pkgs/by-name/pr/pretix/plugins/stretchgoals.nix
deleted file mode 100644
index afdb4616bcd1..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/stretchgoals.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "pretix-avgchart";
-  version = "unstable-2023-11-27";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rixx";
-    repo = "pretix-avgchart";
-    rev = "219816c7ec523a5c23778523b2616ac0c835cb3a";
-    hash = "sha256-1V/0PUvStgQeBQ0v6GoofAgyPmWs3RD+v5ekmAO9vFU=";
-  };
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [
-    "pretix_stretchgoals"
-  ];
-
-  meta = with lib; {
-    description = "Display the average ticket sales price over time";
-    homepage = "https://github.com/rixx/pretix-avgchart";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix b/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
new file mode 100644
index 000000000000..afdb4616bcd1
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/stretchgoals/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "pretix-avgchart";
+  version = "unstable-2023-11-27";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rixx";
+    repo = "pretix-avgchart";
+    rev = "219816c7ec523a5c23778523b2616ac0c835cb3a";
+    hash = "sha256-1V/0PUvStgQeBQ0v6GoofAgyPmWs3RD+v5ekmAO9vFU=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_stretchgoals"
+  ];
+
+  meta = with lib; {
+    description = "Display the average ticket sales price over time";
+    homepage = "https://github.com/rixx/pretix-avgchart";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/zugferd.nix b/pkgs/by-name/pr/pretix/plugins/zugferd.nix
deleted file mode 100644
index 55f2300ab98f..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/zugferd.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-  django,
-  drafthorse,
-  ghostscript_headless,
-}:
-
-buildPythonPackage rec {
-  pname = "pretix-zugferd";
-  version = "2.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pretix";
-    repo = "pretix-zugferd";
-    rev = "v${version}";
-    hash = "sha256-/efhp9B/cw/C3Bok8/E93dOrP9FHfaVZNSwC/j2lNuA=";
-  };
-
-  postPatch = ''
-    substituteInPlace pretix_zugferd/invoice.py \
-      --replace-fail 'fallback="gs"' 'fallback="${lib.getExe ghostscript_headless}"'
-  '';
-
-  pythonRelaxDeps = [ "drafthorse" ];
-
-  build-system = [
-    django
-    pretix-plugin-build
-    setuptools
-  ];
-
-  postBuild = ''
-    make
-  '';
-
-  dependencies = [ drafthorse ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [ "pretix_zugferd" ];
-
-  meta = with lib; {
-    description = "Annotate pretix' invoices with ZUGFeRD data";
-    homepage = "https://github.com/pretix/pretix-zugferd";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/by-name/pr/pretix/plugins/zugferd/package.nix b/pkgs/by-name/pr/pretix/plugins/zugferd/package.nix
new file mode 100644
index 000000000000..55f2300ab98f
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/zugferd/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+  django,
+  drafthorse,
+  ghostscript_headless,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-zugferd";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-zugferd";
+    rev = "v${version}";
+    hash = "sha256-/efhp9B/cw/C3Bok8/E93dOrP9FHfaVZNSwC/j2lNuA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pretix_zugferd/invoice.py \
+      --replace-fail 'fallback="gs"' 'fallback="${lib.getExe ghostscript_headless}"'
+  '';
+
+  pythonRelaxDeps = [ "drafthorse" ];
+
+  build-system = [
+    django
+    pretix-plugin-build
+    setuptools
+  ];
+
+  postBuild = ''
+    make
+  '';
+
+  dependencies = [ drafthorse ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "pretix_zugferd" ];
+
+  meta = with lib; {
+    description = "Annotate pretix' invoices with ZUGFeRD data";
+    homepage = "https://github.com/pretix/pretix-zugferd";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
