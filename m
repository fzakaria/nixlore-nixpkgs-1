From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-snappy: pass pkgs.snappy as snappy-cpp
Date: Mon, 23 Jun 2025 03:21:48 +0000
Message-ID: <419151.patch.c12384329f3c@nixpkgs.nixlore.dev>
In-Reply-To: <419151@nixpkgs.nixlore.dev>
References: <419151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419151/commits/c12384329f3c3e206b546d2625653da875be5b4a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-snappy/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                        | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
index eb6e12df362c..3b0dadc2ac28 100644
--- a/pkgs/development/python-modules/python-snappy/default.nix
+++ b/pkgs/development/python-modules/python-snappy/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   cramjam,
   setuptools,
-  snappy,
+  snappy-cpp,
   unittestCheckHook,
 }:
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = [ snappy ];
+  buildInputs = [ snappy-cpp ];
 
   dependencies = [ cramjam ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf9b1ac4dce5..44808a834e01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14562,7 +14562,9 @@ self: super: with self; {
 
   python-snap7 = callPackage ../development/python-modules/python-snap7 { inherit (pkgs) snap7; };
 
-  python-snappy = callPackage ../development/python-modules/python-snappy { inherit (pkgs) snappy; };
+  python-snappy = callPackage ../development/python-modules/python-snappy {
+    snappy-cpp = pkgs.snappy;
+  };
 
   python-snoo = callPackage ../development/python-modules/python-snoo { };
 
