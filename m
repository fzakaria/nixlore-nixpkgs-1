From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.hatch-babel: init at 0.1.2
Date: Sat, 22 Feb 2025 17:19:03 +0000
Message-ID: <384298.patch.1fcc0d977272@nixpkgs.nixlore.dev>
In-Reply-To: <384298@nixpkgs.nixlore.dev>
References: <384298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384298/commits/1fcc0d977272aa89b18913c92d56db3b91e9180d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hatch-babel/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-babel/default.nix

diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
new file mode 100644
index 000000000000..aa50b406e5ca
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-babel/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  babel,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "hatch-babel";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NiklasRosenstein";
+    repo = "hatch-babel";
+    tag = version;
+    hash = "sha256-qAVuT3NuHAh1ELWzBT3/kvrDdSHqdy/YINCfKgpSk8g=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    babel
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "hatch_babel" ];
+
+  meta = {
+    description = "Hatch build-hook to compile Babel *.po files to *.mo files at build time";
+    homepage = "https://github.com/NiklasRosenstein/hatch-babel";
+    changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed176858c674..e9324e4a9fb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5868,6 +5868,8 @@ self: super: with self; {
 
   hatchling = callPackage ../development/python-modules/hatchling { };
 
+  hatch-babel = callPackage ../development/python-modules/hatch-babel { };
+
   hatch-fancy-pypi-readme = callPackage ../development/python-modules/hatch-fancy-pypi-readme { };
 
   hatch-jupyter-builder = callPackage ../development/python-modules/hatch-jupyter-builder { };
