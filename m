From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.unrar2-cffi: init at 0.4.1
Date: Mon, 02 Dec 2024 17:06:16 +0000
Message-ID: <361155.patch.ad4237d85329@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155/commits/ad4237d85329b704581d94b3149ef5e06dc85528
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unrar2-cffi/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/unrar2-cffi/default.nix

diff --git a/pkgs/development/python-modules/unrar2-cffi/default.nix b/pkgs/development/python-modules/unrar2-cffi/default.nix
new file mode 100644
index 000000000000..3359bf3c758a
--- /dev/null
+++ b/pkgs/development/python-modules/unrar2-cffi/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  cffi,
+  fetchPypi,
+  lib,
+  nix-update-script,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "unrar2-cffi";
+  version = "0.4.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "unrar2_cffi";
+    hash = "sha256-P+MXSmoMiIkk42MEYoJq9Okd1JTVwEPLCjGGXrnpyDM=";
+  };
+
+  build-system = [
+    cffi
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r unrar
+  '';
+
+  pythonImportsCheck = [
+    "unrar.cffi"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Read RAR file from python -- cffi edition";
+    homepage = "https://github.com/noaione/unrar2-cffi";
+    changelog = "https://github.com/noaione/unrar2-cffi/releases/tag/v${version}";
+    license = with lib; [
+      licenses.asl20
+      licenses.unfreeRedistributable # for including unrar
+    ];
+    maintainers = [ lib.maintainers.jwillikers ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 764bab2093a5..b567906a9ffb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18535,6 +18535,8 @@ self: super: with self; {
 
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
+  unrar2-cffi = callPackage ../development/python-modules/unrar2-cffi { };
+
   unrardll = callPackage ../development/python-modules/unrardll { };
 
   unrpa = callPackage ../development/python-modules/unrpa { };
