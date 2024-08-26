From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.hardcaml: init at v0.17
Date: Mon, 26 Aug 2024 18:51:09 +0000
Message-ID: <337528.patch.70ed72395bda@nixpkgs.nixlore.dev>
In-Reply-To: <337528@nixpkgs.nixlore.dev>
References: <337528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337528/commits/70ed72395bda824543da4b542f1a8a37cf947fda
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.17.nix         | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 3a90ca278b62..b388dab4496c 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -686,6 +686,27 @@ with self;
     ];
   };
 
+  hardcaml = janePackage {
+    pname = "hardcaml";
+    hash = "sha256-GfKU6Vdsgplf7FLX2IlD2a1zMdJKO/N4C60397eFLcU=";
+    meta.description = "Hardcaml is an OCaml library for designing hardware";
+    propagatedBuildInputs = [
+      bignum
+      bin_prot
+      core
+      core_kernel
+      jane_rope
+      ppx_compare
+      ppx_sexp_conv
+      sexplib
+      splittable_random
+      stdio
+      ppxlib_jane
+      ppx_jane
+    ];
+    doCheck = false; # hardcaml_waveterm as recursve checkInput dependency
+  };
+
   hex_encode = janePackage {
     pname = "hex_encode";
     hash = "sha256-5DqaCJllphdEreOpzAjT61qb3M6aN9b2xhiUjHVLrvE=";
