From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mariadb: add missing dependency
Date: Wed, 05 Feb 2025 11:58:30 +0000
Message-ID: <379580.patch.358c45a3852c@nixpkgs.nixlore.dev>
In-Reply-To: <379580@nixpkgs.nixlore.dev>
References: <379580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379580/commits/358c45a3852cc87ddfb1a63b1b33e4898c766f69
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mariadb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
index 7b68f6fb62d7..b4b20905dfd4 100644
--- a/pkgs/development/python-modules/mariadb/default.nix
+++ b/pkgs/development/python-modules/mariadb/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   libmysqlclient,
+  packaging,
   lib,
   pythonOlder,
   setuptools,
@@ -29,6 +30,10 @@ buildPythonPackage rec {
 
   buildInputs = [ libmysqlclient ];
 
+  dependencies = [
+    packaging # do not rely on pythonImportsCheck when removing, it pulls in build-system dependencies
+  ];
+
   # Requires a running MariaDB instance
   doCheck = false;
 
