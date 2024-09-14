From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.taxii2-client: init at 2.3.0
Date: Sat, 14 Sep 2024 15:01:06 +0000
Message-ID: <341858.patch.6847ffb2ab52@nixpkgs.nixlore.dev>
In-Reply-To: <341858@nixpkgs.nixlore.dev>
References: <341858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341858/commits/6847ffb2ab5286e0208d64eb6d39c3b5ed0e91a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TAXII 2 client library

https://github.com/oasis-open/cti-taxii-client/
---
 .../python-modules/taxii2-client/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/taxii2-client/default.nix

diff --git a/pkgs/development/python-modules/taxii2-client/default.nix b/pkgs/development/python-modules/taxii2-client/default.nix
new file mode 100644
index 000000000000..49ad9b891630
--- /dev/null
+++ b/pkgs/development/python-modules/taxii2-client/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  pytz,
+  requests,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "taxii2-client";
+  version = "2.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "oasis-open";
+    repo = "cti-taxii-client";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-e22bJdLAlm30vv/xIgLSjcwmzfN0Pwt2JydLgEbA+Is=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pytz
+    requests
+    six
+  ];
+
+  pythonImportsCheck = [ "taxii2client" ];
+
+  meta = {
+    description = "TAXII 2 client library";
+    homepage = "https://github.com/oasis-open/cti-taxii-client/";
+    changelog = "https://github.com/oasis-open/cti-taxii-client/blob/${src.rev}/CHANGES.txt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..e7804f8a525b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15146,6 +15146,8 @@ self: super: with self; {
 
   taxi = callPackage ../development/python-modules/taxi { };
 
+  taxii2-client = callPackage ../development/python-modules/taxii2-client { };
+
   tbats = callPackage ../development/python-modules/tbats { };
 
   tblib = callPackage ../development/python-modules/tblib { };
