From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python311Packages.dist-meta: init at 0.8.0
Date: Mon, 08 Jul 2024 11:31:13 +0000
Message-ID: <325516.patch.f76a6223bf54@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/f76a6223bf54d69cfd1962ad1d67a616f1e8acb6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dist-meta/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/dist-meta/default.nix

diff --git a/pkgs/development/python-modules/dist-meta/default.nix b/pkgs/development/python-modules/dist-meta/default.nix
new file mode 100644
index 000000000000..416f0410de14
--- /dev/null
+++ b/pkgs/development/python-modules/dist-meta/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, domdf-python-tools
+, handy-archives
+, packaging
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "dist-meta";
+  version = "0.8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "repo-helper";
+    repo = "dist-meta";
+    rev = "v${version}";
+    hash = "sha256-0209sZ3DHtKhc6Rb9x6b6/KF8is2Xl+T+oHSy9xjXn8=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    domdf-python-tools
+    handy-archives
+    packaging
+  ];
+
+  pythonImportsCheck = [ "dist_meta" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Parse and create Python distribution metadata";
+    homepage = "https://github.com/repo-helper/dist-meta";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24987255b6cb..9d3c1a1ba79c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3042,6 +3042,8 @@ self: super: with self; {
 
   dissononce = callPackage ../development/python-modules/dissononce { };
 
+  dist-meta = callPackage ../development/python-modules/dist-meta { };
+
   distlib = callPackage ../development/python-modules/distlib { };
 
   distorm3 = callPackage ../development/python-modules/distorm3 { };
