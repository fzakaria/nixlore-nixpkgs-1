From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.memprof-limits: restrict to OCaml < 5.0
Date: Mon, 10 Jun 2024 13:42:52 +0000
Message-ID: <318800.patch.a4384275eeec@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800/commits/a4384275eeecfd3ed3a2d3793429bfd459c5b918
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 .../ocaml-modules/memprof-limits/default.nix  | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 722cea35e773..b5ce46d562c2 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -1,23 +1,26 @@
-{ lib, buildDunePackage, fetchFromGitLab }:
+{ lib, buildDunePackage, fetchFromGitLab, ocaml }:
 
-buildDunePackage rec {
-  pname = "memprof-limits";
-  version = "0.2.1";
+if (lib.versionOlder ocaml.version "5.0.0") then
+  throw "memprof-limits is not available for OCaml ${ocaml.version}"
+else
+  buildDunePackage rec {
+    pname = "memprof-limits";
+    version = "0.2.1";
 
-  src = fetchFromGitLab rec {
-    owner = "gadmm";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
-  };
+    src = fetchFromGitLab rec {
+      owner = "gadmm";
+      repo = pname;
+      rev = "v${version}";
+      hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
+    };
 
-  minimalOCamlVersion = "4.12";
+    minimalOCamlVersion = "4.12";
 
-  meta = with lib; {
-    homepage = "https://ocaml.org/p/memprof-limits/latest";
-    description =
-      "Memory limits, allocation limits, and thread cancellation for OCaml";
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ alizter ];
-  };
-}
+    meta = with lib; {
+      homepage = "https://ocaml.org/p/memprof-limits/latest";
+      description =
+        "Memory limits, allocation limits, and thread cancellation for OCaml";
+      license = licenses.lgpl3;
+      maintainers = with maintainers; [ alizter ];
+    };
+  }
