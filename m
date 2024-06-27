From: "Timothy Jesionowski" <timothy.n.jesionowski+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] better-exceptions: init at 0.3.3
Date: Thu, 27 Jun 2024 11:54:34 +0000
Message-ID: <322887.patch.b290ac35f46e@nixpkgs.nixlore.dev>
In-Reply-To: <322887@nixpkgs.nixlore.dev>
References: <322887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322887/commits/b290ac35f46e8856f5d07d0567bd47b5a38b864c
X-GitHub-Login: TJesionowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../better-exceptions/default.nix             | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/better-exceptions/default.nix

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
new file mode 100644
index 000000000000..cf51ac7278aa
--- /dev/null
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "better_exceptions";
+  version = "0.3.3";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-5Oa8GERNXwTm6JSxA4Hl6SHT1UQkBBgWLH21fp6zRTs=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Pretty and helpful exceptions, automatically";
+    homepage = "https://github.com/qix-/better-exceptions";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff5188e5e649..5a7e6533633d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1534,6 +1534,8 @@ self: super: with self; {
 
   betamax-serializers = callPackage ../development/python-modules/betamax-serializers { };
 
+  better-exceptions = callPackage ../development/python-modules/better-exceptions { };
+
   betterproto = callPackage ../development/python-modules/betterproto { };
 
   beziers = callPackage ../development/python-modules/beziers { };
