From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.miraie-ac: init at 1.1.1
Date: Fri, 04 Jul 2025 18:38:14 +0000
Message-ID: <422479.patch.fee4d7aa5fcf@nixpkgs.nixlore.dev>
In-Reply-To: <422479@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479/commits/fee4d7aa5fcf4fc48272b5b36529d89e7db81eed
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miraie-ac/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/miraie-ac/default.nix

diff --git a/pkgs/development/python-modules/miraie-ac/default.nix b/pkgs/development/python-modules/miraie-ac/default.nix
new file mode 100644
index 000000000000..990535a947af
--- /dev/null
+++ b/pkgs/development/python-modules/miraie-ac/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  aiomqtt,
+  aiohttp,
+  certifi,
+}:
+
+buildPythonPackage rec {
+  pname = "miraie-ac";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "miraie_ac";
+    hash = "sha256-IiRDPz5IcD3Df+vw4YvR3zc0oThGjb7pBJfD4d98h/g=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiomqtt
+    aiohttp
+    certifi
+  ];
+
+  pythonRemoveDeps = [ "asyncio" ];
+
+  pythonImportsCheck = [ "miraie_ac" ];
+
+  meta = {
+    homepage = "https://github.com/rkzofficial/miraie-ac";
+    changelog = "https://github.com/rkzofficial/miraie-ac/releases";
+    description = "Python library for controlling Panasonic Miraie ACs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ananthb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afa1603bc669..deffaafb203a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9227,6 +9227,8 @@ self: super: with self; {
 
   mir-eval = callPackage ../development/python-modules/mir-eval { };
 
+  miraie-ac = callPackage ../development/python-modules/miraie-ac { };
+
   mirakuru = callPackage ../development/python-modules/mirakuru { };
 
   misaka = callPackage ../development/python-modules/misaka { };
