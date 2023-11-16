From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.analytics-python: init at 2.2.3
Date: Thu, 16 Nov 2023 20:12:34 +0000
Message-ID: <267949.patch.326162798804@nixpkgs.nixlore.dev>
In-Reply-To: <267949@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949/commits/3261627988048018709f500ea8cc94465d77afe1
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/python-modules/analytics-python/default.nix

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/top-level/python-packages.nix

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/development/python-modules/analytics-python/default.nix

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

Update pkgs/development/python-modules/analytics-python/default.nix

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>

add self as maintainer

add setuptool

use sri hash
---
 .../analytics-python/default.nix              | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/analytics-python/default.nix

diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
new file mode 100644
index 000000000000..d6b23c57db52
--- /dev/null
+++ b/pkgs/development/python-modules/analytics-python/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, requests
+, monotonic
+, backoff
+, python-dateutil
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "segment-analytics-python";
+  version = "2.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-plFBq25H2zlvW8Vwix25P/mpmILYH+gIIor9Xrtt/l8=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"backoff==1.10.0"' '"backoff>=1.10.0,<3"'
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    monotonic
+    requests
+    backoff
+    python-dateutil
+  ];
+
+  # Almost all tests run against a hosted API, and the few that are mocked are hard to cherry-pick
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "analytics"
+    "analytics.client"
+    "analytics.consumer"
+    "analytics.request"
+    "analytics.utils"
+    "analytics.version"
+  ];
+
+  meta = with lib; {
+    homepage = "https://segment.com/libraries/python";
+    description = "Hassle-free way to integrate analytics into any python application";
+    changelog = "https://github.com/segmentio/analytics-python/blob/${version}/HISTORY.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ haras ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 957f84a120b9..01b94c8d198e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -512,6 +512,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  segment-analytics-python = callPackage ../development/python-modules/segment-analytics-python { };
+
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
 
   android-backup = callPackage ../development/python-modules/android-backup { };
