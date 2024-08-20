From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.oschmod: init at 0.3.12
Date: Tue, 20 Aug 2024 04:21:56 +0000
Message-ID: <335987.patch.6b4c53fe0f97@nixpkgs.nixlore.dev>
In-Reply-To: <335987@nixpkgs.nixlore.dev>
References: <335987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335987/commits/6b4c53fe0f9731d914f34e9829e970781c43a69d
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
index 602d2fcb8acc..8ccbd811177a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9689,6 +9689,8 @@ self: super: with self; {
 
   osc-sdk-python = callPackage ../development/python-modules/osc-sdk-python { };
 
+  oschmod = callPackage ../development/python-modules/oschmod { };
+
   oscpy = callPackage ../development/python-modules/oscpy { };
 
   oscrypto = callPackage ../development/python-modules/oscrypto { };
