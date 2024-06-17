From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.deltachat2: init at 0.6.2
Date: Mon, 17 Jun 2024 15:08:37 +0000
Message-ID: <320554.patch.16fc7e414655@nixpkgs.nixlore.dev>
In-Reply-To: <320554@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554/commits/16fc7e414655eddea2281fbc6c9bb9e11670bd24
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/deltachat2/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/deltachat2/default.nix

diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
new file mode 100644
index 000000000000..c680f700450e
--- /dev/null
+++ b/pkgs/development/python-modules/deltachat2/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchPypi
+, libdeltachat
+, buildPythonPackage
+, deltachat-rpc-server
+, setuptools
+, setuptools-scm
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "deltachat2";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gsvDBoT1xnO/V4YyannIF4Md+fIcsM5mXu6295ZVATo=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  passthru.optional-dependencies = {
+    full = [
+      deltachat-rpc-server
+    ];
+  };
+
+  pythonImportsCheck = [ "deltachat2" ];
+
+  meta = with lib; {
+    description = "Client library for Delta Chat core JSON-RPC interface";
+    homepage = "https://github.com/adbenitez/deltachat2";
+    license = licenses.mpl20;
+    maintainers = libdeltachat.meta.maintainers;
+    mainProgram = "deltachat2";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed6b63eaad2b..dc7bb88351bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2944,6 +2944,8 @@ self: super: with self; {
 
   deltachat = callPackage ../development/python-modules/deltachat { };
 
+  deltachat2 = callPackage ../development/python-modules/deltachat2 { };
+
   deluge-client = callPackage ../development/python-modules/deluge-client { };
 
   demes = callPackage ../development/python-modules/demes { };
