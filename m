From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python312Packages.pymem: init at 1.13.1
Date: Wed, 13 Nov 2024 00:59:51 +0000
Message-ID: <355563.patch.3c7a73995de6@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/3c7a73995de6f9019b043fa4b7e313c42ed3505e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymem/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymem/default.nix

diff --git a/pkgs/development/python-modules/pymem/default.nix b/pkgs/development/python-modules/pymem/default.nix
new file mode 100644
index 000000000000..f01ef5207afb
--- /dev/null
+++ b/pkgs/development/python-modules/pymem/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  setuptools,
+  regex,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "pymem";
+  version = "1.13.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Pymem";
+    hash = "sha256-grUAQOLoUXnccC2T1IV7R14NLrRJvV8cUNP0DrBa4a0=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [ regex ];
+
+  pythonImportsCheck = [ "pymem" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library to manipulate Windows processes";
+    homepage = "https://github.com/srounet/Pymem";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    # While this is a windows-only library, it being on linux systems is harmless and sometimes required.
+    platforms = lib.platforms.windows ++ lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80cf4c5e1fee..566d84317513 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11877,6 +11877,8 @@ self: super: with self; {
 
   pymelcloud = callPackage ../development/python-modules/pymelcloud { };
 
+  pymem = callPackage ../development/python-modules/pymem { };
+
   pymemcache = callPackage ../development/python-modules/pymemcache { };
 
   pymemoize = callPackage ../development/python-modules/pymemoize { };
