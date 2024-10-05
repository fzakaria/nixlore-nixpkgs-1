From: "Mikut" <mikut@mikut.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.requests-unixsocket2: init at 0.4.2
Date: Sat, 05 Oct 2024 23:11:48 +0000
Message-ID: <346752.patch.dc2ce3b6522a@nixpkgs.nixlore.dev>
In-Reply-To: <346752@nixpkgs.nixlore.dev>
References: <346752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346752/commits/dc2ce3b6522ab8944c3295d5e7c87efa046c5c59
X-GitHub-Login: Mikutut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requests-unixsocket2 is a dependency of azure-iot-device Python package
---
 .../requests-unixsocket2/default.nix          | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-unixsocket2/default.nix

diff --git a/pkgs/development/python-modules/requests-unixsocket2/default.nix b/pkgs/development/python-modules/requests-unixsocket2/default.nix
new file mode 100644
index 000000000000..83de0579a020
--- /dev/null
+++ b/pkgs/development/python-modules/requests-unixsocket2/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  pbr,
+
+  requests,
+  poetry-core,
+
+  pytestCheckHook,
+  waitress,
+}:
+
+buildPythonPackage rec {
+  pname = "requests-unixsocket2";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "requests_unixsocket2";
+    hash = "sha256-kpxY7MWYHz0SdmHOueyMduDwjTHFLkSrFGKsDc1VtfU=";
+  };
+
+  nativeBuildInputs = [ pbr ];
+
+  propagatedBuildInputs = [
+    requests
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    waitress
+  ];
+
+  pythonImportsCheck = [ "requests_unixsocket" ];
+
+  meta = with lib; {
+    description = "Use requests to talk HTTP via a UNIX domain socket";
+    homepage = "https://gitlab.com/thelabnyc/requests-unixsocket2";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ mikut ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a99978b2eec4..d64ca82105b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13587,6 +13587,8 @@ self: super: with self; {
 
   requests-unixsocket = callPackage ../development/python-modules/requests-unixsocket { };
 
+  requests-unixsocket2 = callPackage ../development/python-modules/requests-unixsocket2 { };
+
   requests-wsgi-adapter = callPackage ../development/python-modules/requests-wsgi-adapter { };
 
   requirements-detector = callPackage ../development/python-modules/requirements-detector { };
