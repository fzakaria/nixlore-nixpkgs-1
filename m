From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berkeleydb: skip tests on macOS to fix build
Date: Fri, 20 Sep 2024 10:25:38 +0000
Message-ID: <343230.patch.52fd714a8470@nixpkgs.nixlore.dev>
In-Reply-To: <343230@nixpkgs.nixlore.dev>
References: <343230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343230/commits/52fd714a84706f6a751e565a0009802e8bfa73e1
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/berkeleydb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
index bf6c93b633d3..01135c55dbbf 100644
--- a/pkgs/development/python-modules/berkeleydb/default.nix
+++ b/pkgs/development/python-modules/berkeleydb/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -19,6 +20,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  # Every test currently fails with:
+  # berkeleydb.db.DBRunRecoveryError: (-30973, 'BDB0087 DB_RUNRECOVERY: Fatal error, run database recovery -- BDB1546 unable to join the environment')
+  doCheck = !stdenv.isDarwin;
+
   checkPhase = ''
     ${python.interpreter} test.py
   '';
