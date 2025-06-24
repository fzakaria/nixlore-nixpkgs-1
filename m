From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mmengine: fix on python 3.13
Date: Tue, 24 Jun 2025 15:58:01 +0000
Message-ID: <419607.patch.f005289e1232@nixpkgs.nixlore.dev>
In-Reply-To: <419607@nixpkgs.nixlore.dev>
References: <419607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419607/commits/f005289e1232e42a8833fba962de9b2e6d21dfdd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mmengine/default.nix       | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index 3de90cbfd427..816b042cf7bf 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -52,10 +52,22 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace tests/test_config/test_lazy.py \
-      --replace-fail "import numpy.compat" ""
-  '';
+  postPatch =
+    # Fails in python >= 3.13
+    # exec(compile(f.read(), version_file, "exec")) does not populate the locals() namesp
+    # In python 3.13, the locals() dictionary in a function does not automatically update with
+    # changes made by exec().
+    # https://peps.python.org/pep-0558/
+    ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "return locals()['__version__']" \
+          "return '${version}'"
+    ''
+    + ''
+      substituteInPlace tests/test_config/test_lazy.py \
+        --replace-fail "import numpy.compat" ""
+    '';
 
   build-system = [ setuptools ];
 
