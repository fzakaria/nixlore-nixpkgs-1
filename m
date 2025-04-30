From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qpsolvers: update optional dependencies
Date: Wed, 30 Apr 2025 13:43:22 +0000
Message-ID: <403057.patch.1f8e7797dbe3@nixpkgs.nixlore.dev>
In-Reply-To: <403057@nixpkgs.nixlore.dev>
References: <403057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403057/commits/1f8e7797dbe3569d6143c574a080366ef6f2f8bb
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index de0ee8237318..a425ad5ba4e0 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -10,6 +10,7 @@
   # optional dependencies
   clarabel,
   cvxopt,
+  kvxopt,
   daqp,
   ecos,
   gurobipy,
@@ -46,6 +47,7 @@ buildPythonPackage rec {
     # FIXME commented out solvers have not been packaged yet
     clarabel = [ clarabel ];
     cvxopt = [ cvxopt ];
+    kvxopt = [ kvxopt ];
     daqp = [ daqp ];
     ecos = [ ecos ];
     gurobi = [ gurobipy ];
@@ -58,6 +60,7 @@ buildPythonPackage rec {
     # qpalm = [ qpalm ];
     quadprog = [ quadprog ];
     scs = [ scs ];
+    # qpax = [ qpax ]
     open_source_solvers =
       with optional-dependencies;
       lib.flatten [
@@ -66,12 +69,14 @@ buildPythonPackage rec {
         daqp
         ecos
         highs
+        jaxopt
         osqp
         piqp
         proxqp
         # qpalm
         quadprog
         scs
+        # qpax
       ];
   };
 
