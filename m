From: =?utf-8?q?Martin_Povi=C5=A1er?= <povik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yosys: make building with Python binding the default
Date: Thu, 30 Nov 2023 17:17:04 +0000
Message-ID: <271233.patch.509ba0840ba9@nixpkgs.nixlore.dev>
In-Reply-To: <271233@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233/commits/509ba0840ba9bd3148ebcb06ecc7ce04b52b9797
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/yosys/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 1 -
 pkgs/top-level/python-packages.nix           | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
index e68a9b56da82..833c0db468a7 100644
--- a/pkgs/development/compilers/yosys/default.nix
+++ b/pkgs/development/compilers/yosys/default.nix
@@ -19,7 +19,7 @@
 , yosys-bluespec
 , yosys-ghdl
 , yosys-symbiflow
-, enablePython ? false # enable python binding
+, enablePython ? true # enable python binding
 }:
 
 # NOTE: as of late 2020, yosys has switched to an automation robot that
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7571b8c1a928..aaaa3fa90315 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17424,7 +17424,6 @@ with pkgs;
   yasm = callPackage ../development/compilers/yasm { };
 
   yosys = callPackage ../development/compilers/yosys { };
-  yosysWithPython = callPackage ../development/compilers/yosys { enablePython = true; };
   yosys-bluespec = callPackage ../development/compilers/yosys/plugins/bluespec.nix { };
   yosys-ghdl = callPackage ../development/compilers/yosys/plugins/ghdl.nix { };
   yosys-synlig = callPackage ../development/compilers/yosys/plugins/synlig.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1c4c3ce30d5..f6376d9aac69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16023,7 +16023,6 @@ self: super: with self; {
 
   yosys = toPythonModule (pkgs.yosys.override {
     python3 = python;
-    enablePython = true;
   });
 
   youless-api = callPackage ../development/python-modules/youless-api { };
