From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] z3: fix 4.8.5 compile on Python 3.12
Date: Thu, 13 Feb 2025 19:04:40 +0000
Message-ID: <381838.patch.d3481746a130@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/d3481746a1302ea77e84dcc31661b7a853bc0aa2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2cb20cbfc26056e46a86bc72742c4d63332a7834)
---
 pkgs/applications/science/logic/z3/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index a17cc5561cf2..e885ecfdb78e 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -41,6 +41,13 @@ let common = { version, sha256, patches ? [ ], tag ? "z3" }:
     postPatch = lib.optionalString ocamlBindings ''
       export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
       mkdir -p $OCAMLFIND_DESTDIR/stublibs
+    '' + lib.optionalString ((lib.versionAtLeast python.version "3.12") && (lib.versionOlder version "4.8.14")) ''
+      # See https://github.com/Z3Prover/z3/pull/5729. This is a specialization of this patch for 4.8.5.
+      for file in scripts/mk_util.py src/api/python/CMakeLists.txt; do
+        substituteInPlace "$file" \
+          --replace-fail "distutils.sysconfig.get_python_lib()" "sysconfig.get_path('purelib')" \
+          --replace-fail "distutils.sysconfig" "sysconfig"
+      done
     '';
 
     configurePhase = lib.concatStringsSep " "
