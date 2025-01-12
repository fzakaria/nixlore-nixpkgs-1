From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.finitude: fix build
Date: Sun, 12 Jan 2025 11:28:35 +0000
Message-ID: <373149.patch.841b7851dc21@nixpkgs.nixlore.dev>
In-Reply-To: <373149@nixpkgs.nixlore.dev>
References: <373149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373149/commits/841b7851dc2193453c989d7b1f4a1e16740e3744
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/finitude/default.nix        | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/finitude/default.nix b/pkgs/development/python-modules/finitude/default.nix
index cf2e80928f06..6c4ddd2c8c0e 100644
--- a/pkgs/development/python-modules/finitude/default.nix
+++ b/pkgs/development/python-modules/finitude/default.nix
@@ -6,27 +6,29 @@
   pyserial,
   pythonOlder,
   pyyaml,
+  legacy-cgi,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "finitude";
   version = "0.1.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "dulitz";
-    repo = pname;
-    rev = "v${version}";
+    repo = "finitude";
+    tag = "v${version}";
     hash = "sha256-yCI5UCRDhw+dJoTKyjmHbAGBm3by2AyxHKlqCywnLcs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyserial
+    legacy-cgi
     prometheus-client
     pyyaml
   ];
@@ -36,10 +38,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "finitude" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python module to get data from ABCD bus (RS-485) used by Carrier Infinity and Bryant Evolution HVAC systems";
     homepage = "https://github.com/dulitz/finitude";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
