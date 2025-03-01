From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.nifty8: refactor checkPhase
Date: Sat, 01 Mar 2025 11:08:55 +0000
Message-ID: <386061.patch.d2673def8eab@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061/commits/d2673def8eab8ed292ae5267b86b912a9672b85c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nifty8/default.nix         | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index d0f65fec43f3..2c57393731e4 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -70,18 +70,18 @@ buildPythonPackage rec {
     openssh
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    python3 -m pytest test
-
-    if [ "${stdenv.buildPlatform.system}" != "aarch64-linux" ] && \
-       [ "${stdenv.buildPlatform.system}" != "x86_64-darwin" ]; then
-    ${mpi}/bin/mpiexec -n 2 --bind-to none python3 -m pytest test/test_mpi
-    fi
-
-    runHook postCheck
-  '';
+  __darwinAllowLocalNetworking = true;
+  postCheck =
+    lib.optionalString
+      (
+        # Fails on aarch64-linux with:
+        # hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
+        # All nodes which are allocated for this job are already filled.
+        !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      )
+      ''
+        ${lib.getExe' mpi "mpirun"} -n 2 --bind-to none python3 -m pytest test/test_mpi
+      '';
 
   pythonImportsCheck = [ "nifty8" ];
 
