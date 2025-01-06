From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mlx: add upper bound
Date: Mon, 06 Jan 2025 12:25:51 +0000
Message-ID: <371418.patch.e74e8f4924f5@nixpkgs.nixlore.dev>
In-Reply-To: <371418@nixpkgs.nixlore.dev>
References: <371418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371418/commits/e74e8f4924f511107abd5bb66391591e86e6f8f4
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/mlx/default.nix | 45 +++++++++++--------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/default.nix b/pkgs/development/ocaml-modules/mlx/default.nix
index 436fc41ab5da..68f616f6cb0d 100644
--- a/pkgs/development/ocaml-modules/mlx/default.nix
+++ b/pkgs/development/ocaml-modules/mlx/default.nix
@@ -4,30 +4,37 @@
   buildDunePackage,
   ppxlib,
   menhir,
+  ocaml,
 }:
 
-buildDunePackage rec {
+let
   pname = "mlx";
   version = "0.9";
+in
+lib.throwIf (lib.versionAtLeast ocaml.version "5.3")
+  "${pname}-${version} is not available for OCaml ${ocaml.version}"
+  buildDunePackage
+  {
+    inherit pname version;
 
-  minimalOCamlVersion = "4.14";
+    minimalOCamlVersion = "4.14";
 
-  src = fetchFromGitHub {
-    owner = "ocaml-mlx";
-    repo = "mlx";
-    rev = version;
-    hash = "sha256-3hPtyBKD2dp4UJBykOudW6KR2KXPnBuDnuJ1UNLpAp0=";
-  };
+    src = fetchFromGitHub {
+      owner = "ocaml-mlx";
+      repo = "mlx";
+      rev = version;
+      hash = "sha256-3hPtyBKD2dp4UJBykOudW6KR2KXPnBuDnuJ1UNLpAp0=";
+    };
 
-  buildInputs = [
-    ppxlib
-    menhir
-  ];
+    buildInputs = [
+      ppxlib
+      menhir
+    ];
 
-  meta = with lib; {
-    description = "OCaml syntax dialect which adds JSX syntax expressions";
-    homepage = "https://github.com/ocaml-mlx/mlx";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ Denommus ];
-  };
-}
+    meta = with lib; {
+      description = "OCaml syntax dialect which adds JSX syntax expressions";
+      homepage = "https://github.com/ocaml-mlx/mlx";
+      license = licenses.lgpl21Plus;
+      maintainers = with maintainers; [ Denommus ];
+    };
+  }
