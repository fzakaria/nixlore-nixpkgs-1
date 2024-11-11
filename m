From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] mallard-ducktype: init at 1.0.2
Date: Mon, 11 Nov 2024 15:34:49 +0000
Message-ID: <355224.patch.6bd5780275b2@nixpkgs.nixlore.dev>
In-Reply-To: <355224@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224/commits/6bd5780275b2a6acc0bdbbecabea98e23c9964c4
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mallard-ducktype/package.nix  |  4 ++
 .../mallard-ducktype/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ma/mallard-ducktype/package.nix
 create mode 100644 pkgs/development/python-modules/mallard-ducktype/default.nix

diff --git a/pkgs/by-name/ma/mallard-ducktype/package.nix b/pkgs/by-name/ma/mallard-ducktype/package.nix
new file mode 100644
index 000000000000..7a9f1f890e8f
--- /dev/null
+++ b/pkgs/by-name/ma/mallard-ducktype/package.nix
@@ -0,0 +1,4 @@
+{ python3 }:
+
+with python3.pkgs;
+toPythonApplication mallard-ducktype
diff --git a/pkgs/development/python-modules/mallard-ducktype/default.nix b/pkgs/development/python-modules/mallard-ducktype/default.nix
new file mode 100644
index 000000000000..f13d66593ed5
--- /dev/null
+++ b/pkgs/development/python-modules/mallard-ducktype/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mallard-ducktype";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "projectmallard";
+    repo = "mallard-ducktype";
+    tag = version;
+    hash = "sha256-jHjzTBBRBh//bOrdnyCRmZRmpupgDaDRuZGAd75baco=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preCheck
+    pushd tests
+    ./runtests
+    popd
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "mallard" ];
+
+  meta = {
+    description = "Parser for the lightweight Ducktype syntax for Mallard";
+    homepage = "https://github.com/projectmallard/mallard-ducktype";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef71be85705..31abd16d5042 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7863,6 +7863,8 @@ self: super: with self; {
 
   malduck = callPackage ../development/python-modules/malduck { };
 
+  mallard-ducktype = callPackage ../development/python-modules/mallard-ducktype { };
+
   mammoth = callPackage ../development/python-modules/mammoth { };
 
   mamba-ssm = callPackage ../development/python-modules/mamba-ssm { };
