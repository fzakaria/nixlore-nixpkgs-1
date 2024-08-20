From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.oschmod: init at 0.3.12
Date: Tue, 20 Aug 2024 03:44:39 +0000
Message-ID: <335979.patch.301b8c014bd1@nixpkgs.nixlore.dev>
In-Reply-To: <335979@nixpkgs.nixlore.dev>
References: <335979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335979/commits/301b8c014bd1b6d0f883d879a7257cde558cf1f2
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oschmod/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/oschmod/default.nix

diff --git a/pkgs/development/python-modules/oschmod/default.nix b/pkgs/development/python-modules/oschmod/default.nix
new file mode 100644
index 000000000000..18a30b5c31aa
--- /dev/null
+++ b/pkgs/development/python-modules/oschmod/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "oschmod";
+  version = "0.3.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vsmSFvMWFe5lOypch8rPtOS2GEwOn3HaGGMA2srpdPM=";
+  };
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "Change file permissions on Windows, macOS, and Linux";
+    homepage = "https://github.com/yakdriver/oschmod";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gordon-bp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac6b04ff3897..719860058361 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9644,6 +9644,8 @@ self: super: with self; {
 
   osc-sdk-python = callPackage ../development/python-modules/osc-sdk-python { };
 
+  oschmod = callPackage ../development/python-modules/oschmod { };
+
   oscpy = callPackage ../development/python-modules/oscpy { };
 
   oscrypto = callPackage ../development/python-modules/oscrypto { };
