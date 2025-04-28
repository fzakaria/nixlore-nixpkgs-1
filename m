From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octodns-providers.*: autocalling providers using octodns' python
Date: Mon, 28 Apr 2025 19:11:14 +0000
Message-ID: <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
In-Reply-To: <402602@nixpkgs.nixlore.dev>
References: <402602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402602/commits/7e92ae3f3cb72e824863f23627eb4eed8c26e765
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/octodns/default.nix     |  7 +++
 .../octodns/providers/bind/default.nix        | 50 -----------------
 .../octodns/providers/bind/package.nix        | 50 +++++++++++++++++
 .../octodns/providers/cloudflare/default.nix  | 48 -----------------
 .../octodns/providers/cloudflare/package.nix  | 48 +++++++++++++++++
 .../octodns/providers/ddns/default.nix        | 53 -------------------
 .../octodns/providers/ddns/package.nix        | 53 +++++++++++++++++++
 .../octodns/providers/gandi/default.nix       | 50 -----------------
 .../octodns/providers/gandi/package.nix       | 50 +++++++++++++++++
 .../octodns/providers/hetzner/default.nix     | 51 ------------------
 .../octodns/providers/hetzner/package.nix     | 51 ++++++++++++++++++
 .../octodns/providers/powerdns/default.nix    | 52 ------------------
 .../octodns/providers/powerdns/package.nix    | 52 ++++++++++++++++++
 .../octodns/providers/transip/default.nix     | 48 -----------------
 .../octodns/providers/transip/package.nix     | 48 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 +---
 16 files changed, 360 insertions(+), 361 deletions(-)
 delete mode 100644 pkgs/tools/networking/octodns/providers/bind/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/bind/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/cloudflare/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/cloudflare/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/ddns/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/ddns/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/gandi/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/gandi/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/hetzner/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/hetzner/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/powerdns/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/powerdns/package.nix
 delete mode 100644 pkgs/tools/networking/octodns/providers/transip/default.nix
 create mode 100644 pkgs/tools/networking/octodns/providers/transip/package.nix

diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index 618b2a0b57f1..d59389f8b273 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -51,6 +51,13 @@ python3Packages.buildPythonApplication rec {
   pythonImportsCheck = [ "octodns" ];
 
   passthru = {
+    providers = lib.recurseIntoAttrs (
+      lib.packagesFromDirectoryRecursive {
+        inherit (python3Packages) callPackage;
+        directory = ./providers;
+      }
+    );
+
     withProviders =
       ps:
       let
diff --git a/pkgs/tools/networking/octodns/providers/bind/default.nix b/pkgs/tools/networking/octodns/providers/bind/default.nix
deleted file mode 100644
index 6d9ddd5afdc6..000000000000
--- a/pkgs/tools/networking/octodns/providers/bind/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  pythonOlder,
-  dnspython,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "octodns-bind";
-  version = "0.0.6";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-bind";
-    rev = "v${version}";
-    hash = "sha256-IxZr7Wds8wLfJg6rqCtJ59Sg/mCIJ1g9jDJ8CTM7O8w=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    octodns
-    dnspython
-  ];
-
-  env.OCTODNS_RELEASE = 1;
-
-  pythonImportsCheck = [ "octodns_bind" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = " RFC compliant (Bind9) provider for octoDNS";
-    homepage = "https://github.com/octodns/octodns-bind";
-    changelog = "https://github.com/octodns/octodns-bind/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/bind/package.nix b/pkgs/tools/networking/octodns/providers/bind/package.nix
new file mode 100644
index 000000000000..6d9ddd5afdc6
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/bind/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  dnspython,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-bind";
+  version = "0.0.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-bind";
+    rev = "v${version}";
+    hash = "sha256-IxZr7Wds8wLfJg6rqCtJ59Sg/mCIJ1g9jDJ8CTM7O8w=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    octodns
+    dnspython
+  ];
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [ "octodns_bind" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = " RFC compliant (Bind9) provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-bind";
+    changelog = "https://github.com/octodns/octodns-bind/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
deleted file mode 100644
index 11e924e57a10..000000000000
--- a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "octodns-cloudflare";
-  version = "0.0.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-cloudflare";
-    tag = "v${version}";
-    hash = "sha256-VHmi/ClCZCruz0wSSZC81nhN7i31vK29TsYzyrRJNTY=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    octodns
-    requests
-  ];
-
-  pythonImportsCheck = [ "octodns_cloudflare" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests-mock
-  ];
-
-  meta = {
-    description = "Cloudflare API provider for octoDNS";
-    homepage = "https://github.com/octodns/octodns-cloudflare/";
-    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ret2pop ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/package.nix b/pkgs/tools/networking/octodns/providers/cloudflare/package.nix
new file mode 100644
index 000000000000..11e924e57a10
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/cloudflare/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-cloudflare";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-cloudflare";
+    tag = "v${version}";
+    hash = "sha256-VHmi/ClCZCruz0wSSZC81nhN7i31vK29TsYzyrRJNTY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    requests
+  ];
+
+  pythonImportsCheck = [ "octodns_cloudflare" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = {
+    description = "Cloudflare API provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-cloudflare/";
+    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ret2pop ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/ddns/default.nix b/pkgs/tools/networking/octodns/providers/ddns/default.nix
deleted file mode 100644
index d03bf30653b8..000000000000
--- a/pkgs/tools/networking/octodns/providers/ddns/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  setuptools,
-  requests,
-}:
-buildPythonPackage rec {
-  pname = "octodns-ddns";
-  version = "0.2.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-ddns";
-    tag = "v${version}";
-    hash = "sha256-n4dTkJT5UmmEqtN5x2zkJe7NQtjXz3gPwwFnOmMIfIs=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    octodns
-    requests
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/test_octodns_source_ddns.py \
-      --replace-fail "assertEquals" "assertEqual"
-  '';
-
-  env.OCTODNS_RELEASE = 1;
-
-  pythonImportsCheck = [
-    "octodns_ddns"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Simple Dynamic DNS source for octoDNS";
-    homepage = "https://github.com/octodns/octodns-ddns";
-    changelog = "https://github.com/octodns/octodns-ddns/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.provokateurin ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/ddns/package.nix b/pkgs/tools/networking/octodns/providers/ddns/package.nix
new file mode 100644
index 000000000000..d03bf30653b8
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/ddns/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  setuptools,
+  requests,
+}:
+buildPythonPackage rec {
+  pname = "octodns-ddns";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-ddns";
+    tag = "v${version}";
+    hash = "sha256-n4dTkJT5UmmEqtN5x2zkJe7NQtjXz3gPwwFnOmMIfIs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    requests
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_octodns_source_ddns.py \
+      --replace-fail "assertEquals" "assertEqual"
+  '';
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [
+    "octodns_ddns"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Simple Dynamic DNS source for octoDNS";
+    homepage = "https://github.com/octodns/octodns-ddns";
+    changelog = "https://github.com/octodns/octodns-ddns/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.provokateurin ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/gandi/default.nix b/pkgs/tools/networking/octodns/providers/gandi/default.nix
deleted file mode 100644
index 1c5fb133443d..000000000000
--- a/pkgs/tools/networking/octodns/providers/gandi/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "octodns-gandi";
-  version = "0.0.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-gandi";
-    tag = "v${version}";
-    hash = "sha256-L7kDkqTVmU8OqjMS3GkML1xBxEuwb9iyYi/YZBB4NSU=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    octodns
-    requests
-  ];
-
-  pythonImportsCheck = [ "octodns_gandi" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests-mock
-  ];
-
-  meta = with lib; {
-    description = "Gandi v5 API provider for octoDNS";
-    homepage = "https://github.com/octodns/octodns-gandi";
-    changelog = "https://github.com/octodns/octodns-gandi/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/gandi/package.nix b/pkgs/tools/networking/octodns/providers/gandi/package.nix
new file mode 100644
index 000000000000..1c5fb133443d
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/gandi/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-gandi";
+  version = "0.0.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-gandi";
+    tag = "v${version}";
+    hash = "sha256-L7kDkqTVmU8OqjMS3GkML1xBxEuwb9iyYi/YZBB4NSU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    octodns
+    requests
+  ];
+
+  pythonImportsCheck = [ "octodns_gandi" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "Gandi v5 API provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-gandi";
+    changelog = "https://github.com/octodns/octodns-gandi/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/hetzner/default.nix b/pkgs/tools/networking/octodns/providers/hetzner/default.nix
deleted file mode 100644
index e33451922fef..000000000000
--- a/pkgs/tools/networking/octodns/providers/hetzner/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "octodns-hetzner";
-  # the latest release tag is over a year behind.
-  version = "0.0.2-unstable-2023-09-29";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-hetzner";
-    rev = "620840593a520dac9e365240b3ab361ded309c8e";
-    hash = "sha256-WdYy8tc0+PYsKuyp3uqOzbxwhLSZ+06L3JVaTSATEKM=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    octodns
-    requests
-  ];
-
-  pythonImportsCheck = [ "octodns_hetzner" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests-mock
-  ];
-
-  meta = with lib; {
-    description = "Hetzner DNS provider for octoDNS";
-    homepage = "https://github.com/octodns/octodns-hetzner/";
-    changelog = "https://github.com/octodns/octodns-hetzner/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/hetzner/package.nix b/pkgs/tools/networking/octodns/providers/hetzner/package.nix
new file mode 100644
index 000000000000..e33451922fef
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/hetzner/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-hetzner";
+  # the latest release tag is over a year behind.
+  version = "0.0.2-unstable-2023-09-29";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-hetzner";
+    rev = "620840593a520dac9e365240b3ab361ded309c8e";
+    hash = "sha256-WdYy8tc0+PYsKuyp3uqOzbxwhLSZ+06L3JVaTSATEKM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    octodns
+    requests
+  ];
+
+  pythonImportsCheck = [ "octodns_hetzner" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "Hetzner DNS provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-hetzner/";
+    changelog = "https://github.com/octodns/octodns-hetzner/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/powerdns/default.nix b/pkgs/tools/networking/octodns/providers/powerdns/default.nix
deleted file mode 100644
index 844b902bfd0a..000000000000
--- a/pkgs/tools/networking/octodns/providers/powerdns/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "octodns-powerdns";
-  version = "0.0.7";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-powerdns";
-    tag = "v${version}";
-    hash = "sha256-wa/SHyTfj+iHnTq8t+3yzyGn+YULOdI88Aii16qPwPM=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    octodns
-    requests
-  ];
-
-  env.OCTODNS_RELEASE = 1;
-
-  pythonImportsCheck = [ "octodns_powerdns" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests-mock
-  ];
-
-  meta = with lib; {
-    description = "PowerDNS API provider for octoDNS";
-    homepage = "https://github.com/octodns/octodns-powerdns/";
-    changelog = "https://github.com/octodns/octodns-powerdns/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/powerdns/package.nix b/pkgs/tools/networking/octodns/providers/powerdns/package.nix
new file mode 100644
index 000000000000..844b902bfd0a
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/powerdns/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-powerdns";
+  version = "0.0.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-powerdns";
+    tag = "v${version}";
+    hash = "sha256-wa/SHyTfj+iHnTq8t+3yzyGn+YULOdI88Aii16qPwPM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    requests
+  ];
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [ "octodns_powerdns" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "PowerDNS API provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-powerdns/";
+    changelog = "https://github.com/octodns/octodns-powerdns/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/networking/octodns/providers/transip/default.nix b/pkgs/tools/networking/octodns/providers/transip/default.nix
deleted file mode 100644
index 70557d0ae799..000000000000
--- a/pkgs/tools/networking/octodns/providers/transip/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  octodns,
-  pytestCheckHook,
-  setuptools,
-  python-transip,
-}:
-buildPythonPackage rec {
-  pname = "octodns-transip";
-  version = "0.0.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "octodns";
-    repo = "octodns-transip";
-    tag = "v${version}";
-    hash = "sha256-Mq5UwhU7hPK3RgD3TWz6l8Qjtv7VN5TP+3b4ESN2jGs=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    octodns
-    python-transip
-  ];
-
-  env.OCTODNS_RELEASE = 1;
-
-  pythonImportsCheck = [
-    "octodns_transip"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "octoDNS provider that targets Transip DNS";
-    homepage = "https://github.com/octodns/octodns-transip";
-    changelog = "https://github.com/octodns/octodns-transip/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.provokateurin ];
-  };
-}
diff --git a/pkgs/tools/networking/octodns/providers/transip/package.nix b/pkgs/tools/networking/octodns/providers/transip/package.nix
new file mode 100644
index 000000000000..70557d0ae799
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/transip/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  setuptools,
+  python-transip,
+}:
+buildPythonPackage rec {
+  pname = "octodns-transip";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-transip";
+    tag = "v${version}";
+    hash = "sha256-Mq5UwhU7hPK3RgD3TWz6l8Qjtv7VN5TP+3b4ESN2jGs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    python-transip
+  ];
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [
+    "octodns_transip"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "octoDNS provider that targets Transip DNS";
+    homepage = "https://github.com/octodns/octodns-transip";
+    changelog = "https://github.com/octodns/octodns-transip/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.provokateurin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38cd136163d6..066d71b71670 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -421,15 +421,7 @@ with pkgs;
 
   octodns = callPackage ../tools/networking/octodns { };
 
-  octodns-providers = recurseIntoAttrs {
-    bind = python3Packages.callPackage ../tools/networking/octodns/providers/bind { };
-    gandi = python3Packages.callPackage ../tools/networking/octodns/providers/gandi { };
-    hetzner = python3Packages.callPackage ../tools/networking/octodns/providers/hetzner { };
-    powerdns = python3Packages.callPackage ../tools/networking/octodns/providers/powerdns { };
-    cloudflare = python3Packages.callPackage ../tools/networking/octodns/providers/cloudflare { };
-    ddns = python3Packages.callPackage ../tools/networking/octodns/providers/ddns { };
-    transip = python3Packages.callPackage ../tools/networking/octodns/providers/transip { };
-  };
+  octodns-providers = octodns.providers;
 
   oletools = with python3.pkgs; toPythonApplication oletools;
 
