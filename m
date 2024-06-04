From: "Zach Nguyen" <zach@dataxight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.dxpy: init at 0.377.0
Date: Tue, 04 Jun 2024 07:19:19 +0000
Message-ID: <317131.patch.203ddb370300@nixpkgs.nixlore.dev>
In-Reply-To: <317131@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131/commits/203ddb3703006e848ceca837954fa10edd411ffb
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dxpy/default.nix           | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/dxpy/default.nix

diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
new file mode 100644
index 000000000000..90c227497299
--- /dev/null
+++ b/pkgs/development/python-modules/dxpy/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+
+  # runtime dependencies
+  certifi,
+  urllib3,
+  python-dateutil,
+  websocket-client,
+  argcomplete,
+  psutil,
+
+  # optional dependencies
+  xattr,
+}:
+
+let
+  urllib3_210 = urllib3.overrideAttrs (
+    { pname, ... }:
+    rec {
+      inherit pname;
+      version = "2.1.0";
+      src = fetchPypi {
+        inherit pname version;
+        hash = "sha256-33qor7AUj6eEiOeJmyxZtfT/z6gubFTMud03wde1LVQ=";
+      };
+    }
+  );
+in
+buildPythonPackage rec {
+  pname = "dxpy";
+  version = "0.379.0";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Cc8eQYvg/JHdI+6RboPqzR9fO6qJckhPcT4c1O0IH/E=";
+  };
+
+  dependencies = [
+    certifi
+    urllib3_210
+    python-dateutil
+    websocket-client
+    argcomplete
+    psutil
+  ];
+
+  passthru.optional-dependencies = [ xattr ];
+
+  # Tests require pandas 1.3.5, which requires too much compilation effort (in Nix).
+  doCheck = false;
+
+  pythonImportChecks = [ "dxpy" ];
+
+  meta = {
+    changelog = "https://github.com/dnanexus/dx-toolkit/blob/v0.379.0/CHANGELOG.md";
+    description = "DNAnexus Platform API bindings";
+    homepage = "https://github.com/dnanexus/dx-toolkit/tree/v0.379.0/src/python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ giang ];
+    mainProgram = "dx";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41059f238981..6a5933bd40ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4577,6 +4577,8 @@ self: super: with self; {
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
 
+  dxpy = callPackage ../development/python-modules/dxpy { };
+
   dyn = callPackage ../development/python-modules/dyn { };
 
   dynaconf = callPackage ../development/python-modules/dynaconf { };
