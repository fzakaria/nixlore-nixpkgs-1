From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] python3Packages.sonic-client: init at 1.0.0
Date: Sat, 09 Nov 2024 20:02:33 +0000
Message-ID: <354836.patch.409745545e55@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/409745545e558fd15e5835de97cdbf6c55453642
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sonic-client/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/sonic-client/default.nix

diff --git a/pkgs/development/python-modules/sonic-client/default.nix b/pkgs/development/python-modules/sonic-client/default.nix
new file mode 100644
index 000000000000..4b003f24b591
--- /dev/null
+++ b/pkgs/development/python-modules/sonic-client/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "sonic-client";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/jJMc1RnBIjthIR/amcn08tfs2dcubYTltz1cg5aymY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  doCheck = false; # No tests
+
+  pythonImportsCheck = [ "sonic" ];
+
+  meta = {
+    description = "Python client for sonic search backend.";
+    homepage = "https://github.com/xmonader/python-sonic-client";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a4794ffb424..b7bbabeca794 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15079,6 +15079,8 @@ self: super: with self; {
 
   sonarr = callPackage ../development/python-modules/sonarr { };
 
+  sonic-client = callPackage ../development/python-modules/sonic-client { };
+
   sonos-websocket = callPackage ../development/python-modules/sonos-websocket { };
 
   sopel = callPackage ../development/python-modules/sopel { };
