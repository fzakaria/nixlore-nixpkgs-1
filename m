From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.leanclient: init at 0.1.13
Date: Sat, 12 Jul 2025 17:38:15 +0000
Message-ID: <424646.patch.e812b5f80fb7@nixpkgs.nixlore.dev>
In-Reply-To: <424646@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646/commits/e812b5f80fb7fe870458541f5be7ae91bad359d2
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/leanclient/default.nix     | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/leanclient/default.nix

diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
new file mode 100644
index 000000000000..a806a7511022
--- /dev/null
+++ b/pkgs/development/python-modules/leanclient/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  orjson,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "leanclient";
+  version = "0.1.13";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-cSow9A4AnKnv3y0HUkeM28FYRsgCBTRKVpWDpCH1juc=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    orjson
+    tqdm
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Lean client library for Python";
+    homepage = "https://pypi.org/project/leanclient/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wvhulle ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0a0858c3d26..c8dc63c93739 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7931,6 +7931,8 @@ self: super: with self; {
 
   leanblueprint = callPackage ../development/python-modules/leanblueprint { };
 
+  leanclient = callPackage ../development/python-modules/leanclient { };
+
   leaone-ble = callPackage ../development/python-modules/leaone-ble { };
 
   leather = callPackage ../development/python-modules/leather { };
