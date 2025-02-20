From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.idbutils: init at 1.0.1
Date: Thu, 20 Feb 2025 04:22:55 +0000
Message-ID: <383553.patch.4b8fe4554153@nixpkgs.nixlore.dev>
In-Reply-To: <383553@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553/commits/4b8fe45541537d7bba331af2978f643fc02f6d90
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/idbutils/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/idbutils/default.nix

diff --git a/pkgs/development/python-modules/idbutils/default.nix b/pkgs/development/python-modules/idbutils/default.nix
new file mode 100644
index 000000000000..6668aa76f7cc
--- /dev/null
+++ b/pkgs/development/python-modules/idbutils/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  sqlalchemy,
+  requests,
+  python-dateutil,
+  tqdm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "idbutils";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tcgoetz";
+    repo = "utilities";
+    tag = version;
+    hash = "sha256-niscY7sURrJ7YcPKbI6ByU03po6Hfxm0gHbvmDa6TgM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    sqlalchemy
+    requests
+    python-dateutil
+    tqdm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "idbutils" ];
+
+  meta = {
+    description = "Python utilities useful for database and internal apps";
+    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/tcgoetz/utilities";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 125ba193228c..a6286077c186 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6262,6 +6262,8 @@ self: super: with self; {
 
   id = callPackage ../development/python-modules/id { };
 
+  idbutils = callPackage ../development/python-modules/idbutils { };
+
   identify = callPackage ../development/python-modules/identify { };
 
   idna = callPackage ../development/python-modules/idna { };
