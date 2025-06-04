From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rich-color-ext: init at 0.1.9
Date: Wed, 04 Jun 2025 03:23:31 +0000
Message-ID: <413778.patch.bb1c67ab81ea@nixpkgs.nixlore.dev>
In-Reply-To: <413778@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778/commits/bb1c67ab81ea725f33c214cdf52d29311d6c198c
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-color-ext/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/rich-color-ext/default.nix

diff --git a/pkgs/development/python-modules/rich-color-ext/default.nix b/pkgs/development/python-modules/rich-color-ext/default.nix
new file mode 100644
index 000000000000..340fce8591ec
--- /dev/null
+++ b/pkgs/development/python-modules/rich-color-ext/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  loguru,
+  nix-update-script,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "rich-color-ext";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maxludden";
+    repo = "rich-color-ext";
+    tag = "v${version}";
+    hash = "sha256-lqcve6txI/QhK230kPD1V0cG76qXY6JwKuNSbQ/zNLk=";
+  };
+
+  # Upstream mistakenly lists pytest as a runtime dependency.
+  pythonRemoveDeps = [ "pytest" ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    loguru
+    rich
+  ];
+
+  pythonImportsCheck = [ "rich_color_ext" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extra named CSS colors and HEX utilities for Rich";
+    homepage = "https://github.com/maxludden/rich-color-ext";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.luochen1990 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa0726fd3d55..de83bc39b0e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18249,6 +18249,8 @@ self: super: with self; {
 
   rich-click = callPackage ../development/python-modules/rich-click { };
 
+  rich-color-ext = callPackage ../development/python-modules/rich-color-ext { };
+
   rich-pixels = callPackage ../development/python-modules/rich-pixels { };
 
   rich-rst = callPackage ../development/python-modules/rich-rst { };
