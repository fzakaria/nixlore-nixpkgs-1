From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.corallium: init at 0.3.3
Date: Thu, 05 Jun 2025 23:14:44 +0000
Message-ID: <414371.patch.cf8b634d9ea1@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/cf8b634d9ea1ba03943d71b4fb6578b921e77d11
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0b695e2551777f09253207afffeee52f4f24fc0)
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
index 1f183e538345..e88908e2eebd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2865,6 +2865,8 @@ self: super: with self; {
 
   coqpit = callPackage ../development/python-modules/coqpit { };
 
+  corallium = callPackage ../development/python-modules/corallium { };
+
   coreapi = callPackage ../development/python-modules/coreapi { };
 
   coredis = callPackage ../development/python-modules/coredis { };
