From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.sysv-ipc: rename from sysv_ipc
Date: Sun, 07 Jan 2024 11:57:11 +0000
Message-ID: <279355.patch.f85116aa0d54@nixpkgs.nixlore.dev>
In-Reply-To: <279355@nixpkgs.nixlore.dev>
References: <279355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279355/commits/f85116aa0d54e30ac4850176436b0cd5333c4d32
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sysv-ipc/default.nix       | 24 +++++++++++++++++++
 .../python-modules/sysv_ipc/default.nix       | 23 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 26 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/sysv-ipc/default.nix
 delete mode 100644 pkgs/development/python-modules/sysv_ipc/default.nix

diff --git a/pkgs/development/python-modules/sysv-ipc/default.nix b/pkgs/development/python-modules/sysv-ipc/default.nix
new file mode 100644
index 000000000000..e6e1db135a05
--- /dev/null
+++ b/pkgs/development/python-modules/sysv-ipc/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "sysv-ipc";
+  version = "1.1.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "sysv_ipc";
+    inherit version;
+    sha256 = "0f063cbd36ec232032e425769ebc871f195a7d183b9af32f9901589ea7129ac3";
+  };
+
+  meta = with lib; {
+    description = "SysV IPC primitives (semaphores, shared memory and message queues)";
+    license = licenses.bsd3;
+    homepage = "http://semanchuk.com/philip/sysv_ipc/";
+    maintainers = with maintainers; [ ris ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/sysv_ipc/default.nix b/pkgs/development/python-modules/sysv_ipc/default.nix
deleted file mode 100644
index faf5b5d7d992..000000000000
--- a/pkgs/development/python-modules/sysv_ipc/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-}:
-
-buildPythonPackage rec {
-  pname = "sysv_ipc";
-  version = "1.1.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0f063cbd36ec232032e425769ebc871f195a7d183b9af32f9901589ea7129ac3";
-  };
-
-  meta = with lib; {
-    description = "SysV IPC primitives (semaphores, shared memory and message queues)";
-    license = licenses.bsd3;
-    homepage = "http://semanchuk.com/philip/sysv_ipc/";
-    maintainers = with maintainers; [ ris ];
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 55637f24f480..fad1cba94af4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -447,6 +447,7 @@ mapAliases ({
   suds-jurko = throw "suds-jurko has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-02-27
   supervise_api = supervise-api; # added 2023-10-11
   suseapi = throw "suseapi has been removed because it is no longer maintained"; # added 2023-02-27
+  sysv_ipc = sysv-ipc; # added 2024-01-07
   tensorflow-bin_2 = tensorflow-bin; # added 2021-11-25
   tensorflow-build_2 = tensorflow-build; # added 2021-11-25
   tensorflow-estimator = tensorflow-estimator-bin; # added 2023-01-17
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6036bfd2fd3d..a8beca87595d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13918,7 +13918,7 @@ self: super: with self; {
     inherit (pkgs) systemd;
   };
 
-  sysv_ipc = callPackage ../development/python-modules/sysv_ipc { };
+  sysv-ipc = callPackage ../development/python-modules/sysv-ipc { };
 
   syrupy = callPackage ../development/python-modules/syrupy { };
 
