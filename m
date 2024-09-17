From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.lammps: disable tests if GPU package is enabled
Date: Tue, 17 Sep 2024 12:47:59 +0000
Message-ID: <342532.patch.794bec4609bf@nixpkgs.nixlore.dev>
In-Reply-To: <342532@nixpkgs.nixlore.dev>
References: <342532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342532/commits/794bec4609bf82743ad30b8b848dd15b28e2b2a1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lammps/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/lammps/default.nix b/pkgs/development/python-modules/lammps/default.nix
index b9e0f45402d0..1267792855b0 100644
--- a/pkgs/development/python-modules/lammps/default.nix
+++ b/pkgs/development/python-modules/lammps/default.nix
@@ -12,8 +12,11 @@ buildPythonPackage {
   inherit (lammps) pname version src;
 
   env = {
+    # Needed for tests
     inherit LAMMPS_SHARED_LIB;
   };
+  # Don't perform checks if GPU is enabled - because libcuda.so cannot be opened in the sandbox
+  doCheck = if lammps.passthru.packages ? GPU then !lammps.passthru.packages.GPU else true;
   preConfigure = ''
     cd python
     # Upstream assumes that the shared library is located in the same directory
