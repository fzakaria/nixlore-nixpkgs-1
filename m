From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.corallium: init at 0.3.3
Date: Tue, 12 Mar 2024 07:53:47 +0000
Message-ID: <295245.patch.c0b695e25517@nixpkgs.nixlore.dev>
In-Reply-To: <295245@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245/commits/c0b695e2551777f09253207afffeee52f4f24fc0
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/corallium/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/corallium/default.nix

diff --git a/pkgs/development/python-modules/corallium/default.nix b/pkgs/development/python-modules/corallium/default.nix
new file mode 100644
index 000000000000..ca85cdde1f6f
--- /dev/null
+++ b/pkgs/development/python-modules/corallium/default.nix
@@ -0,0 +1,44 @@
+{
+  beartype,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  pydantic,
+  python,
+  rich,
+  tomli,
+}:
+buildPythonPackage rec {
+  pname = "corallium";
+  version = "0.3.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "KyleKing";
+    repo = pname;
+    rev = version;
+    hash = "sha256-fZzm3o8EwegNG+sYn8lbPz60NMyA/OzGFUf/J/lbGbI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies =
+    [
+      beartype
+      pydantic
+      rich
+    ]
+    ++ lib.optionals (python.pythonOlder "3.11") [
+      tomli
+    ];
+
+  meta = with lib; {
+    description = "Shared functionality for calcipy-ecosystem";
+    homepage = "https://corallium.kyleking.me";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ed4467014cb..e796d3a0017c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2877,6 +2877,8 @@ self: super: with self; {
 
   coqpit = callPackage ../development/python-modules/coqpit { };
 
+  corallium = callPackage ../development/python-modules/corallium { };
+
   coreapi = callPackage ../development/python-modules/coreapi { };
 
   coredis = callPackage ../development/python-modules/coredis { };
