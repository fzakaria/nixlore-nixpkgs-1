From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] exchange-calendars: init at 4.5
Date: Thu, 14 Dec 2023 04:30:20 +0000
Message-ID: <274139.patch.24321bd8fc91@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/24321bd8fc91408f85a483fbe7c5daab489b1c20
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../exchange-calendars/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/exchange-calendars/default.nix

diff --git a/pkgs/development/python-modules/exchange-calendars/default.nix b/pkgs/development/python-modules/exchange-calendars/default.nix
new file mode 100644
index 000000000000..247ea794bef0
--- /dev/null
+++ b/pkgs/development/python-modules/exchange-calendars/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, setuptools-scm, pytestCheckHook, pandas, numpy, toolz, korean-lunar-calendar
+, pyluach }:
+
+buildPythonPackage rec {
+  pname = "exchange_calendars";
+  version = "4.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gdxfksftFk33oV8LI7PrHAfk8xVi5lm0N0hrM3mgRQw=";
+  };
+
+  nativeBuildInputs = [ setuptools setuptools-scm ];
+
+  propagatedBuildInputs = [ numpy pandas toolz korean-lunar-calendar pyluach ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "exchange_calendars" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/gerrymanoim/exchange_calendars/releases/tag/${version}";
+    description = "Calendars for various securities exchanges.";
+    homepage = "https://github.com/gerrymanoim/exchange_calendars";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fe88ed9a9af..4e0fe51d4bd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8448,6 +8448,8 @@ self: super: with self; {
 
   detecta = callPackage ../development/python-modules/detecta { };
 
+  exchange-calendars = callPackage ../development/python-modules/exchange-calendars { };
+
   pyluach = callPackage ../development/python-modules/pyluach { };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };
