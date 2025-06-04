From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rich-gradient: init at 0.3.13
Date: Wed, 04 Jun 2025 03:23:32 +0000
Message-ID: <413778.patch.261dae2ba4b6@nixpkgs.nixlore.dev>
In-Reply-To: <413778@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778/commits/261dae2ba4b6f651cf4bde2c59b7ed6f5c3a9c1e
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-gradient/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/rich-gradient/default.nix

diff --git a/pkgs/development/python-modules/rich-gradient/default.nix b/pkgs/development/python-modules/rich-gradient/default.nix
new file mode 100644
index 000000000000..c5abad3b4c86
--- /dev/null
+++ b/pkgs/development/python-modules/rich-gradient/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  loguru,
+  nix-update-script,
+  requests,
+  rich,
+  rich-color-ext,
+}:
+
+buildPythonPackage rec {
+  pname = "rich-gradient";
+  version = "0.3.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maxludden";
+    repo = "rich-gradient";
+    tag = "v${version}";
+    hash = "sha256-blCvJErQMsj+nV/Djw4ltbaC0kGtkIkeNTooJTF5HkM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    loguru
+    requests
+    rich
+    rich-color-ext
+  ];
+
+  pythonImportsCheck = [ "rich_gradient" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text gradient generator for the Rich library";
+    homepage = "https://github.com/maxludden/rich-gradient";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.luochen1990 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de83bc39b0e4..8bb54968be37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18251,6 +18251,8 @@ self: super: with self; {
 
   rich-color-ext = callPackage ../development/python-modules/rich-color-ext { };
 
+  rich-gradient = callPackage ../development/python-modules/rich-gradient { };
+
   rich-pixels = callPackage ../development/python-modules/rich-pixels { };
 
   rich-rst = callPackage ../development/python-modules/rich-rst { };
