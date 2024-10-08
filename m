From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.plover-modal-dictionary: init at 0.0.3
Date: Tue, 08 Oct 2024 21:32:37 +0000
Message-ID: <347354.patch.37d3a6b55660@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354/commits/37d3a6b556603e8af18c15e64f3620ae85bd6b85
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-modal-dictionary/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-modal-dictionary/default.nix

diff --git a/pkgs/development/python-modules/plover-modal-dictionary/default.nix b/pkgs/development/python-modules/plover-modal-dictionary/default.nix
new file mode 100644
index 000000000000..4bb434e23aea
--- /dev/null
+++ b/pkgs/development/python-modules/plover-modal-dictionary/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  plover,
+  setuptools,
+  pythonImportsCheckHook,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "plover-modal-dictionary";
+  version = "0.0.3";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  meta = with lib; {
+    description = "Modal Dictionaries for Plover";
+    maintainers = with maintainers; [ twey ];
+    license = licenses.gpl2Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qLr5H6ZvPhzG4Wa6dK45iReABO0EvA5+2afp2ctnc1A=";
+  };
+
+  nativeCheckInputs = [
+    pythonImportsCheckHook
+  ];
+
+  propagatedBuildInputs = [ plover ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f30954a7dcb..0978c7408d43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9900,6 +9900,8 @@ self: super: with self; {
 
   plover-last-translation = callPackage ../development/python-modules/plover-last-translation { };
 
+  plover-modal-dictionary = callPackage ../development/python-modules/plover-modal-dictionary { };
+
   plover-stitching = callPackage ../development/python-modules/plover-stitching { };
 
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
