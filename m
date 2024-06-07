From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tinygrad: fan out the cache during check phase
Date: Fri, 07 Jun 2024 12:47:02 +0000
Message-ID: <318001.patch.5b2a0f9d4f47@nixpkgs.nixlore.dev>
In-Reply-To: <318001@nixpkgs.nixlore.dev>
References: <318001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318001/commits/5b2a0f9d4f47bd54beb3610a3d08d8d6416f209c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 760b29c1adfc..8bbedae21f78 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -109,8 +109,17 @@ buildPythonPackage rec {
     transformers
   ];
 
+  # fan out the caches to avoid `sqlite3.OperationalError: database is locked`
+  # during checkPhase, due to pytest-xdist
   preCheck = ''
-    export HOME=$(mktemp -d)
+    export CACHEDB=test/.cachedb
+    cat <<"EOF" >> test/conftest.py
+    import pytest, tinygrad.helpers, pathlib
+    @pytest.fixture(autouse=True)
+    def per_worker_cachedb(worker_id):
+        old = pathlib.Path(tinygrad.helpers.CACHEDB)
+        tinygrad.helpers.CACHEDB = str(old.parent / f"worker-{worker_id}" / old.name)
+    EOF
   '';
 
   disabledTests =
