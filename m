From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.portolan: init at 1.0.1
Date: Sat, 20 Apr 2024 18:38:28 +0000
Message-ID: <305602.patch.ca753007299c@nixpkgs.nixlore.dev>
In-Reply-To: <305602@nixpkgs.nixlore.dev>
References: <305602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305602/commits/ca753007299ce9661c262b25a08515b0a0341bd7
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/portolan/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/portolan/default.nix

diff --git a/pkgs/development/python-modules/portolan/default.nix b/pkgs/development/python-modules/portolan/default.nix
new file mode 100644
index 000000000000..5406db521256
--- /dev/null
+++ b/pkgs/development/python-modules/portolan/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "portolan";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "fitnr";
+    repo = "portolan";
+    rev = "v${version}";
+    hash = "sha256-zKloFO7uCLkqgayxC11JRfMpNxIR+UkT/Xabb9AH8To=";
+  };
+
+  pythonImportsCheck = [ "portolan" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/fitnr/portolan";
+    description = "Convert between compass points and degrees";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ eliandoran ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eea2739e42d3..f3a465858bf4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10191,6 +10191,8 @@ self: super: with self; {
 
   portend = callPackage ../development/python-modules/portend { };
 
+  portolan = callPackage ../development/python-modules/portolan { };
+
   port-for = callPackage ../development/python-modules/port-for { };
 
   portpicker = callPackage ../development/python-modules/portpicker { };
