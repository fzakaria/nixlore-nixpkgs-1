From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dukpy: mark as broken on clang platforms
Date: Sat, 01 Mar 2025 22:51:06 +0000
Message-ID: <386247.patch.f82b910f0248@nixpkgs.nixlore.dev>
In-Reply-To: <386247@nixpkgs.nixlore.dev>
References: <386247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386247/commits/f82b910f0248674ce321a1876dbeec8631910fe3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/amol-/dukpy/issues/82
---
 pkgs/development/python-modules/dukpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
index 1591b3cf435a..56855361d5f0 100644
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
@@ -55,5 +56,8 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ruby0b ];
     mainProgram = "dukpy";
+    # error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
+    # https://github.com/amol-/dukpy/issues/82
+    broken = stdenv.cc.isClang;
   };
 }
