From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] hydra-check: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:14 +0000
Message-ID: <295499.patch.de7e4ee15023@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/de7e4ee15023569ef80e674e21838886500da7a0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-check/package.nix | 6 ++++++
 pkgs/top-level/all-packages.nix         | 6 ++++--
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hy/hydra-check/package.nix

diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
new file mode 100644
index 000000000000..60065edfb617
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-check/package.nix
@@ -0,0 +1,6 @@
+{ lib
+, python3Packages
+}:
+
+with python3Packages;
+toPythonApplication hydra-check
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d49d5a542419..0463d672ebf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -265,6 +265,10 @@ with pkgs;
     python3Packages = python310Packages;
   };
 
+  hydra-check = callPackage ../by-name/hy/hydra-check/package.nix {
+    python3Packages = python310Packages;
+  };
+
   aocd = with python3Packages; toPythonApplication aocd;
 
   aesfix = callPackage ../tools/security/aesfix { };
@@ -21626,8 +21630,6 @@ with pkgs;
 
   hydraAntLogger = callPackage ../development/libraries/java/hydra-ant-logger { };
 
-  hydra-check = with python3.pkgs; toPythonApplication hydra-check;
-
   hyena = callPackage ../development/libraries/hyena { };
 
   hyperscan = callPackage ../development/libraries/hyperscan { };
