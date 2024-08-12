From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python312Packages.pyseventeentrack: init at 1.0.0
Date: Mon, 12 Aug 2024 21:35:21 +0000
Message-ID: <334241.patch.e54aee570053@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/e54aee570053619f089237839cb109f1607760cc
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyseventeentrack/default.nix              | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyseventeentrack/default.nix

diff --git a/pkgs/development/python-modules/pyseventeentrack/default.nix b/pkgs/development/python-modules/pyseventeentrack/default.nix
new file mode 100644
index 000000000000..8433e5590eea
--- /dev/null
+++ b/pkgs/development/python-modules/pyseventeentrack/default.nix
@@ -0,0 +1,57 @@
+{
+  aiohttp,
+  aresponses,
+  attrs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  lib,
+  poetry-core,
+  pytestCheckHook,
+  pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "pyseventeentrack";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "shaiu";
+    repo = "pyseventeentrack";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-J5pYtJrEvShRXE/NwbYdmcUhCc5dmDZmJWS550NvRD0=";
+  };
+
+  patches = [
+    # https://github.com/shaiu/pyseventeentrack/pull/4
+    (fetchpatch2 {
+      name = "use-poetry-core.patch";
+      url = "https://github.com/shaiu/pyseventeentrack/commit/6feef4fb29544933836de0a9c06bf85e5105c8bf.patch";
+      hash = "sha256-l6lHWRAoRhYouNT43nb7fYA4RMsmC6rCJOKYTJN8vAU=";
+    })
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    attrs
+    pytz
+  ];
+
+  pythonImportsCheck = [ "pyseventeentrack" ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/shaiu/pyseventeentrack/releases/tag/v${version}";
+    description = "Simple Python API for 17track.net";
+    homepage = "https://github.com/shaiu/pyseventeentrack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d424dd6e8d91..673d67b142aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12209,6 +12209,8 @@ self: super: with self; {
 
   pyserial = callPackage ../development/python-modules/pyserial { };
 
+  pyseventeentrack = callPackage ../development/python-modules/pyseventeentrack { };
+
   pysftp = callPackage ../development/python-modules/pysftp { };
 
   pyshp = callPackage ../development/python-modules/pyshp { };
