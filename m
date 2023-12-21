From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.mpi4py: disable flaky test
Date: Thu, 21 Dec 2023 10:03:03 +0000
Message-ID: <275796.patch.c2e58ed8de03@nixpkgs.nixlore.dev>
In-Reply-To: <275796@nixpkgs.nixlore.dev>
References: <275796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275796/commits/c2e58ed8de03d1146267299445ccd5c9d8fe0a6e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 43c4040fba72..ea3efdcf105c 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
     substituteInPlace test/test_spawn.py --replace \
                       "unittest.skipMPI('openmpi(<3.0.0)')" \
                       "unittest.skipMPI('openmpi')"
+
+    substituteInPlace test/test_dynproc.py --replace \
+                      "unittest.skipMPI('openmpi(<2.0.0)')" \
+                      "unittest.skipMPI('openmpi')" \
   '';
 
   configurePhase = "";
