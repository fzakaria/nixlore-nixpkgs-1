From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ruff: cosmetic change
Date: Tue, 07 Jan 2025 17:36:46 +0000
Message-ID: <371865.patch.64282cb0118a@nixpkgs.nixlore.dev>
In-Reply-To: <371865@nixpkgs.nixlore.dev>
References: <371865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371865/commits/64282cb0118ac9a899777e6514f95687e9ccad4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruff/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix               | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ruff/default.nix b/pkgs/development/python-modules/ruff/default.nix
index 8f5efa9a240b..8155727dc221 100644
--- a/pkgs/development/python-modules/ruff/default.nix
+++ b/pkgs/development/python-modules/ruff/default.nix
@@ -1,12 +1,12 @@
 {
   buildPythonPackage,
-  pkgs,
+  ruff,
   rustPlatform,
   installShellFiles,
 }:
 
 buildPythonPackage {
-  inherit (pkgs.ruff)
+  inherit (ruff)
     pname
     version
     src
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0091441a6438..7a341d150247 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14323,7 +14323,9 @@ self: super: with self; {
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
 
-  ruff = callPackage ../development/python-modules/ruff { };
+  ruff = callPackage ../development/python-modules/ruff {
+    inherit (pkgs) ruff;
+  };
 
   ruff-api = callPackage ../development/python-modules/ruff-api { };
 
