From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pywam: init at 0.0.1
Date: Sat, 14 Oct 2023 16:01:16 +0000
Message-ID: <261087.patch.201818fa4588@nixpkgs.nixlore.dev>
In-Reply-To: <261087@nixpkgs.nixlore.dev>
References: <261087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261087/commits/201818fa4588dc509c0c6a839942d8f9408dca83
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywam/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywam/default.nix

diff --git a/pkgs/development/python-modules/pywam/default.nix b/pkgs/development/python-modules/pywam/default.nix
new file mode 100644
index 000000000000..f3aaad4b0e52
--- /dev/null
+++ b/pkgs/development/python-modules/pywam/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "pywam";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ew33gz2Ddax4w4Zz7XTpMj+Pj8yy+tNsSpL1B6xYDQI=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "pywam" ];
+
+  meta = with lib; {
+    description = "Library built on AsyncIO for communicating with Samsung Wireless Audio speakers (WAM)";
+    homepage = "https://github.com/Strixx76/pywam";
+    changelog = "https://github.com/Strixx76/pywam/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    mainProgram = "pywam";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59f376278189..1c5463e3e617 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11699,6 +11699,8 @@ self: super: with self; {
 
   pywal = callPackage ../development/python-modules/pywal { };
 
+  pywam = callPackage ../development/python-modules/pywam { };
+
   pywatchman = callPackage ../development/python-modules/pywatchman { };
 
   pywaterkotte = callPackage ../development/python-modules/pywaterkotte { };
