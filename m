From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.gardena-bluetooth: init at 1.4.1
Date: Tue, 19 Dec 2023 19:10:07 +0000
Message-ID: <275476.patch.7e54887353cd@nixpkgs.nixlore.dev>
In-Reply-To: <275476@nixpkgs.nixlore.dev>
References: <275476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275476/commits/7e54887353cd8bfb10863d343605e34af5f7c91e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gardena-bluetooth/default.nix             | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/gardena-bluetooth/default.nix

diff --git a/pkgs/development/python-modules/gardena-bluetooth/default.nix b/pkgs/development/python-modules/gardena-bluetooth/default.nix
new file mode 100644
index 000000000000..fb71990c99df
--- /dev/null
+++ b/pkgs/development/python-modules/gardena-bluetooth/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, asyncclick
+, bleak
+, bleak-retry-connector
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pytest-asyncio
+, pytestCheckHook
+, pythonOlder
+, tzlocal
+}:
+
+buildPythonPackage rec {
+  pname = "gardena-bluetooth";
+  version = "1.4.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "elupus";
+    repo = "gardena-bluetooth";
+    rev = "refs/tags/${version}";
+    hash = "sha256-WnurxoSzzNTNxz6S1HSKb/lTuOyox6fG2I0Hlj95Ub0=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    bleak
+    bleak-retry-connector
+    tzlocal
+  ];
+
+  passthru.optional-dependencies = {
+    cli = [
+      asyncclick
+     ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "gardena_bluetooth"
+  ];
+
+  meta = with lib; {
+    description = "Module for interacting with Gardena Bluetooth";
+    homepage = "https://github.com/elupus/gardena-bluetooth";
+    changelog = "https://github.com/elupus/gardena-bluetooth/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61f359558431..9da19c47a37a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4378,6 +4378,8 @@ self: super: with self; {
 
   gaphas = callPackage ../development/python-modules/gaphas { };
 
+  gardena-bluetooth = callPackage ../development/python-modules/gardena-bluetooth { };
+
   garminconnect-aio = callPackage ../development/python-modules/garminconnect-aio { };
 
   garminconnect = callPackage ../development/python-modules/garminconnect { };
