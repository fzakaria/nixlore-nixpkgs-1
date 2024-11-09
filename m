From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] python3Packages.python-statemachine: init at 2.4.0
Date: Sat, 09 Nov 2024 20:02:35 +0000
Message-ID: <354836.patch.70e322a9b3d1@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/70e322a9b3d1fffa638d2988b1ac94aaeeae2177
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-statemachine/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-statemachine/default.nix

diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
new file mode 100644
index 000000000000..0a195066aeff
--- /dev/null
+++ b/pkgs/development/python-modules/python-statemachine/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydot,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-sugar,
+  pytest-mock,
+  pytest-benchmark,
+  pytest-asyncio,
+  django,
+  pytest-django,
+}:
+
+buildPythonPackage rec {
+  pname = "python-statemachine";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fgmacedo";
+    repo = "python-statemachine";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ykC0jTPgCikHx+oKSqv+tKtlWZDQ1KBqf6G4qJelcQc=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  optional-dependencies = {
+    diagrams = [ pydot ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-sugar
+    pytest-mock
+    pytest-benchmark
+    pytest-asyncio
+    django
+    pytest-django
+    pydot
+  ];
+
+  pythonImportsCheck = [ "statemachine" ];
+
+  meta = {
+    description = "Python Finite State Machines made easy";
+    homepage = "https://github.com/fgmacedo/python-statemachine";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fdaa49536d73..eb6bf7a1c479 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13352,6 +13352,8 @@ self: super: with self; {
 
   python-sql = callPackage ../development/python-modules/python-sql { };
 
+  python-statemachine = callPackage ../development/python-modules/python-statemachine { };
+
   python-stdnum = callPackage ../development/python-modules/python-stdnum { };
 
   python-technove = callPackage ../development/python-modules/python-technove { };
