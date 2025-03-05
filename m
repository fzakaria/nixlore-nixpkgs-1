From: "Tyler Hardin" <th020394@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exchange-calendars: init at 4.9
Date: Wed, 05 Mar 2025 21:12:31 +0000
Message-ID: <387403.patch.f521f813b4b9@nixpkgs.nixlore.dev>
In-Reply-To: <387403@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403/commits/f521f813b4b9d22609957fc1ba29824994b0d367
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../exchange-calendars/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/exchange-calendars/default.nix

diff --git a/pkgs/development/python-modules/exchange-calendars/default.nix b/pkgs/development/python-modules/exchange-calendars/default.nix
new file mode 100644
index 000000000000..3b8099a8af97
--- /dev/null
+++ b/pkgs/development/python-modules/exchange-calendars/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  pandas,
+  korean-lunar-calendar,
+  toolz,
+  pyluach,
+
+  pytestCheckHook,
+  hypothesis,
+}:
+
+buildPythonPackage rec {
+  pname = "exchange-calendars";
+  version = "4.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gerrymanoim";
+    repo = "exchange_calendars";
+    tag = version;
+    hash = "sha256-qGQ2XcA4jlT4bCWZsVKQ37okBbQlIHXLyxdzDxfBwGw=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    korean-lunar-calendar
+    toolz
+    pandas
+    pyluach
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ hypothesis ];
+
+  pythonImportsCheck = [ "exchange_calendars" ];
+
+  disabledTests = [ "test_xphs_calendar.py" ];
+
+  meta = with lib; {
+    description = "Library for defining and querying calendars for security exchanges";
+    homepage = "https://github.com/gerrymanoim/exchange_calendars";
+    license = licenses.asl20;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = [ maintainers.thardin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c12435e17a4..078af6551bdb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4614,6 +4614,8 @@ self: super: with self; {
 
   exceptiongroup = callPackage ../development/python-modules/exceptiongroup { };
 
+  exchange-calendars = callPackage ../development/python-modules/exchange-calendars { };
+
   exchangelib = callPackage ../development/python-modules/exchangelib { };
 
   exdown = callPackage ../development/python-modules/exdown { };
