From: "Cody Hiar" <cody@hiar.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jwt: rename to python3Packages.jwt
Date: Fri, 10 Nov 2023 17:54:49 +0000
Message-ID: <266711.patch.c4da593b47d2@nixpkgs.nixlore.dev>
In-Reply-To: <266711@nixpkgs.nixlore.dev>
References: <266711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266711/commits/c4da593b47d2ad7a7917b0f36bcdda94794ecb45
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jwt/default.nix            | 47 +++++++++++++++++++
 .../python-modules/python-jwt/default.nix     | 47 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/jwt/default.nix
 delete mode 100644 pkgs/development/python-modules/python-jwt/default.nix

diff --git a/pkgs/development/python-modules/jwt/default.nix b/pkgs/development/python-modules/jwt/default.nix
new file mode 100644
index 000000000000..7e21b4f45a21
--- /dev/null
+++ b/pkgs/development/python-modules/jwt/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, cryptography
+, freezegun
+, pytestCheckHook
+, pytest-cov
+}:
+
+buildPythonPackage rec {
+  pname = "jwt";
+  version = "1.3.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    inherit version;
+    owner = "GehirnInc";
+    repo = "python-jwt";
+    rev = "v${version}";
+    hash = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
+  };
+
+  postPatch = ''
+    # pytest-flake8 is incompatible flake8 6.0.0 and currently unmaintained
+    substituteInPlace setup.cfg --replace "--flake8" ""
+  '';
+
+  propagatedBuildInputs = [
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    freezegun
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "jwt" ];
+
+  meta = with lib; {
+    description = "JSON Web Token library for Python 3";
+    homepage = "https://github.com/GehirnInc/python-jwt";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ thornycrackers ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-jwt/default.nix b/pkgs/development/python-modules/python-jwt/default.nix
deleted file mode 100644
index 7e21b4f45a21..000000000000
--- a/pkgs/development/python-modules/python-jwt/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, cryptography
-, freezegun
-, pytestCheckHook
-, pytest-cov
-}:
-
-buildPythonPackage rec {
-  pname = "jwt";
-  version = "1.3.1";
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    inherit version;
-    owner = "GehirnInc";
-    repo = "python-jwt";
-    rev = "v${version}";
-    hash = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
-  };
-
-  postPatch = ''
-    # pytest-flake8 is incompatible flake8 6.0.0 and currently unmaintained
-    substituteInPlace setup.cfg --replace "--flake8" ""
-  '';
-
-  propagatedBuildInputs = [
-    cryptography
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    freezegun
-    pytest-cov
-  ];
-
-  pythonImportsCheck = [ "jwt" ];
-
-  meta = with lib; {
-    description = "JSON Web Token library for Python 3";
-    homepage = "https://github.com/GehirnInc/python-jwt";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ thornycrackers ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1744dce840f1..73e7ce81aed7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5857,6 +5857,8 @@ self: super: with self; {
 
   jwcrypto = callPackage ../development/python-modules/jwcrypto { };
 
+  jwt = callPackage ../development/python-modules/jwt { };
+
   jxmlease = callPackage ../development/python-modules/jxmlease { };
 
   k-diffusion = callPackage ../development/python-modules/k-diffusion { };
@@ -8281,8 +8283,6 @@ self: super: with self; {
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
 
-  python-jwt = callPackage ../development/python-modules/python-jwt { };
-
   python-ndn = callPackage ../development/python-modules/python-ndn { };
 
   python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };
