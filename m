From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.issubclass: init at 0.1.2
Date: Wed, 26 Mar 2025 09:42:27 +0000
Message-ID: <393351.patch.8837283fb6f5@nixpkgs.nixlore.dev>
In-Reply-To: <393351@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351/commits/8837283fb6f5dc5e1ac86f3fb8e85fc8d55b1e18
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/issubclass/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/issubclass/default.nix

diff --git a/pkgs/development/python-modules/issubclass/default.nix b/pkgs/development/python-modules/issubclass/default.nix
new file mode 100644
index 000000000000..041ec408e62e
--- /dev/null
+++ b/pkgs/development/python-modules/issubclass/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "issubclass";
+  version = "0.1.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "zmievsa";
+    repo = "issubclass";
+    tag = version;
+    hash = "sha256-a4EUbQY5duicnxuwtpBQ/7UBmtmeU+ZaySEnT4lmgLs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "issubclass" ];
+
+  meta = {
+    description = "issubclass() builtin that doesn't raise TypeError when arguments are not classes";
+    homepage = "https://pypi.org/project/issubclass";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..caca6c353f9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7199,6 +7199,8 @@ self: super: with self; {
 
   israel-rail-api = callPackage ../development/python-modules/israel-rail-api { };
 
+  issubclass = callPackage ../development/python-modules/issubclass { };
+
   itables = callPackage ../development/python-modules/itables { };
 
   itanium-demangler = callPackage ../development/python-modules/itanium-demangler { };
