From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-datadriver: init at 1.11.2
Date: Tue, 24 Jun 2025 17:29:38 +0000
Message-ID: <419633.patch.bccf8cb74993@nixpkgs.nixlore.dev>
In-Reply-To: <419633@nixpkgs.nixlore.dev>
References: <419633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419633/commits/bccf8cb749932798c9ed45d4dafa7da9013111c2
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-datadriver/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/robotframework-datadriver/default.nix

diff --git a/pkgs/development/python-modules/robotframework-datadriver/default.nix b/pkgs/development/python-modules/robotframework-datadriver/default.nix
new file mode 100644
index 000000000000..3fcc1bda94ce
--- /dev/null
+++ b/pkgs/development/python-modules/robotframework-datadriver/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  version = "1.11.2";
+  pname = "robotframework-datadriver";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "robotframework_datadriver"; # the package file has an underscore instead of a dash
+    sha256 = "sha256-x1o7iFbhQTMeZaIqa+0agmMiHuba2CHVJvkykYV2//0=";
+  };
+
+  meta = with lib; {
+    description = "Library to provide Data-Driven testing with CSV tables to Robot Framework";
+    homepage = "https://github.com/Snooz82/robotframework-datadriver/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tobiasBora ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2797bb768dd8..a2515a510c2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15533,6 +15533,8 @@ self: super: with self; {
     callPackage ../development/python-modules/robotframework-databaselibrary
       { };
 
+  robotframework-datadriver = callPackage ../development/python-modules/robotframework-datadriver { };
+
   robotframework-excellib = callPackage ../development/python-modules/robotframework-excellib { };
 
   robotframework-pythonlibcore =
