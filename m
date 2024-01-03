From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pythonPackages.pywebpack: init at unstable-2022-06-26
Date: Wed, 03 Jan 2024 12:12:17 +0000
Message-ID: <278472.patch.071623b5dcde@nixpkgs.nixlore.dev>
In-Reply-To: <278472@nixpkgs.nixlore.dev>
References: <278472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278472/commits/071623b5dcde235436cef81a2179e5dc57c25396
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywebpack/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywebpack/default.nix

diff --git a/pkgs/development/python-modules/pywebpack/default.nix b/pkgs/development/python-modules/pywebpack/default.nix
new file mode 100644
index 000000000000..39c64dd74b1e
--- /dev/null
+++ b/pkgs/development/python-modules/pywebpack/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchpatch,
+  pynpm,
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pywebpack";
+  version = "unstable-2022-06-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inveniosoftware";
+    repo = "pywebpack";
+    rev = "0ce57fb8445a1697acd74a1dd2902b9de279b48c";
+    hash = "sha256-Pl3WCjsk4bJ0cHlMPAwGvaBMh8m/QnMyXsO0wgV+wKg=";
+  };
+
+  patches =
+    [
+      # npm: change deps merging algorithm
+      (fetchpatch {
+        url = "https://github.com/inveniosoftware/pywebpack/pull/39.patch";
+        hash = "sha256-NN6PBeH4CouyB5X4Uj5hftcshKMserE8U6WdZSDY8rE=";
+      })
+    ];
+
+  nativeBuildInputs = [
+    python3.pkgs.babel
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [ pynpm ];
+
+  pythonImportsCheck = [ "pywebpack" ];
+
+  meta = with lib; {
+    description = "Webpack integration layer for Python";
+    homepage = "https://github.com/inveniosoftware/pywebpack";
+    changelog = "https://github.com/inveniosoftware/pywebpack/blob/${src.rev}/CHANGES.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ thubrecht ];
+    mainProgram = "pywebpack";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ecedb275c19..24a1674f73cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12571,6 +12571,8 @@ self: super: with self; {
 
   pyweatherflowudp = callPackage ../development/python-modules/pyweatherflowudp { };
 
+  pywebpack = callPackage ../development/python-modules/pywebpack { };
+
   pywebpush = callPackage ../development/python-modules/pywebpush { };
 
   pywebview = callPackage ../development/python-modules/pywebview { };
