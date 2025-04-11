From: "gjhenrique" <me@gjhenrique.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.onelogin_2: init at 2.0.4
Date: Fri, 11 Apr 2025 14:00:25 +0000
Message-ID: <397946.patch.3bf5af19d8f7@nixpkgs.nixlore.dev>
In-Reply-To: <397946@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946/commits/3bf5af19d8f732f56d6edb78b3e640c8dcacd1e0
X-GitHub-Login: gjhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/onelogin/2.nix | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/onelogin/2.nix

diff --git a/pkgs/development/python-modules/onelogin/2.nix b/pkgs/development/python-modules/onelogin/2.nix
new file mode 100644
index 000000000000..d3bd065dbf82
--- /dev/null
+++ b/pkgs/development/python-modules/onelogin/2.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  defusedxml,
+  fetchFromGitHub,
+  lib,
+  python-dateutil,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "onelogin";
+  version = "2.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "onelogin";
+    repo = "onelogin-python-sdk";
+    rev = version;
+    hash = "sha256-KfrYvsNr+RZOTmhJHYcLhxvKy00vUmejvcX9d1e6Rqo=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    defusedxml
+    python-dateutil
+  ];
+
+  postConfigure = ''
+    substituteInPlace setup.py \
+      --replace-fail "defusedxml>=0.6.0" "defusedxml"
+  '';
+
+  pythonImportsCheck = [ "onelogin" ];
+
+  meta = with lib; {
+    description = "OpenAPI Specification for OneLogin";
+    homepage = "https://github.com/onelogin/onelogin-python-sdk";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gjhenrique ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cd403ed99c1..4ee0974762e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10147,6 +10147,8 @@ self: super: with self; {
 
   onelogin = callPackage ../development/python-modules/onelogin { };
 
+  onelogin_2 = callPackage ../development/python-modules/onelogin/2.nix { };
+
   onetimepad = callPackage ../development/python-modules/onetimepad { };
 
   onetimepass = callPackage ../development/python-modules/onetimepass { };
