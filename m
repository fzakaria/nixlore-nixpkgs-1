From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xandikos: move to pkgs/by-name
Date: Thu, 31 Oct 2024 13:43:34 +0000
Message-ID: <352604.patch.a377a2898776@nixpkgs.nixlore.dev>
In-Reply-To: <352604@nixpkgs.nixlore.dev>
References: <352604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352604/commits/a377a2898776f10d86f5933f7ca0e67a34590ca4
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xandikos/package.nix | 50 ++++++++++++++++++++++++++++
 pkgs/servers/xandikos/default.nix    | 50 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/xa/xandikos/package.nix
 delete mode 100644 pkgs/servers/xandikos/default.nix

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
new file mode 100644
index 000000000000..cfaeef7b1315
--- /dev/null
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "xandikos";
+  version = "0.2.12";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "jelmer";
+    repo = "xandikos";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wdEwIVN9dkLVj8oe+2eh5n258pZRfKgLgzVCmwafCis=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    aiohttp-openmetrics
+    dulwich
+    defusedxml
+    icalendar
+    jinja2
+    multidict
+    pytz
+    vobject
+  ];
+
+  passthru.tests.xandikos = nixosTests.xandikos;
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Lightweight CalDAV/CardDAV server";
+    homepage = "https://github.com/jelmer/xandikos";
+    license = licenses.gpl3Plus;
+    changelog = "https://github.com/jelmer/xandikos/blob/v${version}/NEWS";
+    maintainers = with maintainers; [ _0x4A6F ];
+    mainProgram = "xandikos";
+  };
+}
diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
deleted file mode 100644
index cfaeef7b1315..000000000000
--- a/pkgs/servers/xandikos/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  nixosTests,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "xandikos";
-  version = "0.2.12";
-  pyproject = true;
-
-  disabled = python3Packages.pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "jelmer";
-    repo = "xandikos";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-wdEwIVN9dkLVj8oe+2eh5n258pZRfKgLgzVCmwafCis=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    aiohttp
-    aiohttp-openmetrics
-    dulwich
-    defusedxml
-    icalendar
-    jinja2
-    multidict
-    pytz
-    vobject
-  ];
-
-  passthru.tests.xandikos = nixosTests.xandikos;
-
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "Lightweight CalDAV/CardDAV server";
-    homepage = "https://github.com/jelmer/xandikos";
-    license = licenses.gpl3Plus;
-    changelog = "https://github.com/jelmer/xandikos/blob/v${version}/NEWS";
-    maintainers = with maintainers; [ _0x4A6F ];
-    mainProgram = "xandikos";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7d3dfb91154..bf397d2ed95f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23525,8 +23525,6 @@ with pkgs;
 
   x265 = callPackage ../development/libraries/x265 { };
 
-  xandikos = callPackage ../servers/xandikos { };
-
   inherit (callPackages ../development/libraries/xapian { })
     xapian_1_4;
   xapian = xapian_1_4;
