From: "hexchen" <hexchen@lilwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.bundlewrap-pass: init at 1.0.2
Date: Wed, 08 Nov 2023 12:23:11 +0000
Message-ID: <266258.patch.159fb6447488@nixpkgs.nixlore.dev>
In-Reply-To: <266258@nixpkgs.nixlore.dev>
References: <266258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266258/commits/159fb644748849a5b77a4b571c9798e8055aaa71
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bundlewrap-pass/default.nix               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/bundlewrap-pass/default.nix

diff --git a/pkgs/development/python-modules/bundlewrap-pass/default.nix b/pkgs/development/python-modules/bundlewrap-pass/default.nix
new file mode 100644
index 000000000000..0b8068a14948
--- /dev/null
+++ b/pkgs/development/python-modules/bundlewrap-pass/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, bundlewrap
+, pass
+}:
+
+buildPythonPackage rec {
+  pname = "bundlewrap-pass";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3KmUTTOQ46TiKXNkKLRweMEe5m/zJ1gvAVJttJBdzik=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [ bundlewrap pass ];
+
+  # upstream has no checks
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "bwpass"
+  ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/bundlewrap-pass";
+    description = "Use secrets from pass in your BundleWrap repo";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ hexchen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b6015544d7a..ba5e63ba9ecc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1806,6 +1806,8 @@ self: super: with self; {
 
   bundlewrap-keepass = callPackage ../development/python-modules/bundlewrap-keepass { };
 
+  bundlewrap-pass = callPackage ../development/python-modules/bundlewrap-pass { };
+
   bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
 
   busypie = callPackage ../development/python-modules/busypie { };
