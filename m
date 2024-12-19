From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.beaupy: init at 3.10.1
Date: Thu, 19 Dec 2024 09:06:02 +0000
Message-ID: <366468.patch.5082194b9969@nixpkgs.nixlore.dev>
In-Reply-To: <366468@nixpkgs.nixlore.dev>
References: <366468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366468/commits/5082194b99693b91b6544677c132838f4f1e33a7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beaupy/default.nix         | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/beaupy/default.nix

diff --git a/pkgs/development/python-modules/beaupy/default.nix b/pkgs/development/python-modules/beaupy/default.nix
new file mode 100644
index 000000000000..33e5a8e5eeca
--- /dev/null
+++ b/pkgs/development/python-modules/beaupy/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  emoji,
+  python-yakh,
+  questo,
+  rich,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "beaupy";
+  version = "3.10.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "petereon";
+    repo = "beaupy";
+    rev = "v${version}";
+    hash = "sha256-tN78OV0Ks1MIdqVh8yisTgK4dOaKqYlZxvIoCa44eAI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    emoji
+    python-yakh
+    questo
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "beaupy"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A Python library of interactive CLI elements you have been looking for";
+    homepage = "https://github.com/petereon/beaupy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f48e7ed099e8..e5dd681a2d8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1591,6 +1591,8 @@ self: super: with self; {
 
   beartype = callPackage ../development/python-modules/beartype { };
 
+  beaupy = callPackage ../development/python-modules/beaupy { };
+
   beautiful-date = callPackage ../development/python-modules/beautiful-date { };
 
   beautifulsoup4 = callPackage ../development/python-modules/beautifulsoup4 { };
