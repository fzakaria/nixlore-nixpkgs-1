From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python311Packages.angr: add optional-dependencies
Date: Wed, 17 Jan 2024 00:24:32 +0000
Message-ID: <281429.patch.39ecf67d17e6@nixpkgs.nixlore.dev>
In-Reply-To: <281429@nixpkgs.nixlore.dev>
References: <281429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281429/commits/39ecf67d17e6508ab532831efdab6a630bb4d093
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/angr/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 06a884aaa0b3..a0c24ddc4376 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -25,6 +25,7 @@
 , pythonRelaxDepsHook
 , pyvex
 , rich
+, sqlalchemy
 , rpyc
 , setuptools
 , sortedcontainers
@@ -87,6 +88,12 @@ buildPythonPackage rec {
     unique-log-filter
   ];
 
+  passthru.optional-dependencies = {
+    AngrDB = [
+      sqlalchemy
+    ];
+  };
+
   setupPyBuildFlags = lib.optionals stdenv.isLinux [
     "--plat-name"
     "linux"
