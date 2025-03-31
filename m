From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python313Packages.cassandra-driver: mark as broken for Python >= 3.13
Date: Mon, 31 Mar 2025 16:37:17 +0000
Message-ID: <394954.patch.dda8c5c4593a@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/dda8c5c4593ad6cc7cd48a2272cbd70ceb9933d1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 5ad23b111c49..20923a4ea908 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -21,6 +21,7 @@
   twisted,
   setuptools,
   distutils,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -114,6 +115,8 @@ buildPythonPackage rec {
   };
 
   meta = {
+    # cassandra/io/libevwrapper.c:668:10: error: implicit declaration of function ‘PyEval_ThreadsInitialized’ []
+    broken = pythonAtLeast "3.13";
     description = "Python client driver for Apache Cassandra";
     homepage = "http://datastax.github.io/python-driver";
     changelog = "https://github.com/datastax/python-driver/blob/${version}/CHANGELOG.rst";
