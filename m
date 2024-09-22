From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyflipper: init at 0.18-unstable-2024-04-15
Date: Sun, 22 Sep 2024 14:18:48 +0000
Message-ID: <343729.patch.f6c2abe75144@nixpkgs.nixlore.dev>
In-Reply-To: <343729@nixpkgs.nixlore.dev>
References: <343729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343729/commits/f6c2abe75144bb5dd814c7757b137a46434fdbe9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflipper/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyflipper/default.nix

diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
new file mode 100644
index 000000000000..b1bb716f3b93
--- /dev/null
+++ b/pkgs/development/python-modules/pyflipper/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyserial,
+  websocket-client,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyflipper";
+  version = "0.18-unstable-2024-04-15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wh00hw";
+    repo = "pyFlipper";
+    rev = "e8a82a25eb766fac53a2e6e5fff6505f60cf0897";
+    hash = "sha256-CQ6oVVkLxyoNoe7L0USfal1980VkfiuHc4cqXTsZ2Jc=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ pyserial websocket-client ];
+
+  pythonImportsCheck = [
+    "pyflipper"
+  ];
+
+  meta = with lib; {
+    description = "Flipper Zero Python CLI Wrapper";
+    homepage = "https://github.com/wh00hw/pyFlipper";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9231aecd6e8..88c0c4acf0cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11257,6 +11257,8 @@ self: super: with self; {
 
   pyflume = callPackage ../development/python-modules/pyflume { };
 
+  pyflipper = callPackage ../development/python-modules/pyflipper { };
+
   pyfma = callPackage ../development/python-modules/pyfma { };
 
   pyfribidi = callPackage ../development/python-modules/pyfribidi { };
