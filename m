From: "Alexander" <tm.barber100@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.doubleratchet: init at 1.1.0
Date: Tue, 29 Apr 2025 03:18:34 +0000
Message-ID: <402718.patch.eb434087ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <402718@nixpkgs.nixlore.dev>
References: <402718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402718/commits/eb434087ee8dd938ebac257199a475e89567334c
X-GitHub-Login: Rodev007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doubleratchet/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/doubleratchet/default.nix

diff --git a/pkgs/development/python-modules/doubleratchet/default.nix b/pkgs/development/python-modules/doubleratchet/default.nix
new file mode 100644
index 000000000000..8b4340fb7557
--- /dev/null
+++ b/pkgs/development/python-modules/doubleratchet/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  pydantic,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "doubleratchet";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-doubleratchet";
+    tag = "v${version}";
+    hash = "sha256-yoph3u7LjGjSPi1hFlXzWmSNkCXvY/ocTt2MKa+F1fs=";
+  };
+
+  strictDeps = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cryptography
+    pydantic
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "doubleratchet" ];
+
+  meta = {
+    description = "Python implementation of the Double Ratchet algorithm";
+    homepage = "https://github.com/Syndace/python-doubleratchet";
+    changelog = "https://github.com/Syndace/python-doubleratchet/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ axler1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e55fc8f1efc8..b2469c34449e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4124,6 +4124,8 @@ self: super: with self; {
 
   dotwiz = callPackage ../development/python-modules/dotwiz { };
 
+  doubleratchet = callPackage ../development/python-modules/doubleratchet { };
+
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
 
   dparse = callPackage ../development/python-modules/dparse { };
