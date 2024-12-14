From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.kui: init at 1.8.1
Date: Sat, 14 Dec 2024 08:52:52 +0000
Message-ID: <365139.patch.d14d8a972c0e@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/d14d8a972c0e1f50e10b892ffb8f7ffb1805bcaa
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kui/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/kui/default.nix

diff --git a/pkgs/development/python-modules/kui/default.nix b/pkgs/development/python-modules/kui/default.nix
new file mode 100644
index 000000000000..800b356c31eb
--- /dev/null
+++ b/pkgs/development/python-modules/kui/default.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  baize,
+  pdm-pep517,
+  pydantic,
+  typing-extensions,
+}:
+buildPythonPackage rec {
+  pname = "kui";
+  version = "1.8.1";
+  src = fetchFromGitHub {
+    owner = "abersheeran";
+    repo = "kui";
+    tag = "v${version}";
+    hash = "sha256-NgjOBIBfXTnsCq8eaD+EgaHkI7i+1NR1Te0e8au6NpU=";
+  };
+
+  pyproject = true;
+
+  propagatedBuildInputs = [
+    baize
+    pdm-pep517
+    pydantic
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "kui" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Easy-to-use web framework";
+    homepage = "https://kui.aber.sh/";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b8019c5de270..e6238b0ab970 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7023,6 +7023,8 @@ self: super: with self; {
 
   kubernetes-asyncio = callPackage ../development/python-modules/kubernetes-asyncio { };
 
+  kui = callPackage ../development/python-modules/kui { };
+
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
   l18n = callPackage ../development/python-modules/l18n { };
