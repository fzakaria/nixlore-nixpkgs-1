From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.copier-template-tester: init at 2.1.1
Date: Thu, 05 Jun 2025 23:14:45 +0000
Message-ID: <414371.patch.0f39dd1becee@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/0f39dd1becee384b9e83a6321e30aa861f9689ab
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75150f354dfe7034e3fadfc2f830b9201a0fa31e)
---
 .../copier-template-tester/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/copier-template-tester/default.nix

diff --git a/pkgs/development/python-modules/copier-template-tester/default.nix b/pkgs/development/python-modules/copier-template-tester/default.nix
new file mode 100644
index 000000000000..e03cf9700c8d
--- /dev/null
+++ b/pkgs/development/python-modules/copier-template-tester/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  copier,
+  corallium,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  poetry-dynamic-versioning,
+}:
+buildPythonPackage rec {
+  pname = "copier-template-tester";
+  version = "2.1.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "KyleKing";
+    repo = pname;
+    rev = version;
+    hash = "sha256-q1SNsy5CbBmGTGVejSN8P8BkdiasZjnW8BWMXOfSD1s=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    copier
+    corallium
+  ];
+
+  meta = with lib; {
+    description = "ctt: CLI and pre-commit tool for testing copier";
+    homepage = "https://copier-template-tester.kyleking.me";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e88908e2eebd..ff243b8e3553 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2861,6 +2861,8 @@ self: super: with self; {
 
   copier = callPackage ../development/python-modules/copier { };
 
+  copier-template-tester = callPackage ../development/python-modules/copier-template-tester { };
+
   copykitten = callPackage ../development/python-modules/copykitten { };
 
   coqpit = callPackage ../development/python-modules/coqpit { };
