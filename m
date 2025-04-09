From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/10]_ocamlPackages.ocamlformat=5F0=5F26=5F2:_disable_f?= =?utf-8?q?or_OCaml_=E2=89=A5_5.3?=
Date: Wed, 09 Apr 2025 20:37:14 +0000
Message-ID: <397478.patch.ef7d361ee018@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/ef7d361ee0184b76c6177ac761dc29389e5491cf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
index f41abb136091..dc2671a265f0 100644
--- a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
@@ -18,6 +18,7 @@ lib.throwIf
   (
     lib.versionAtLeast ocaml.version "5.0" && !lib.versionAtLeast version "0.23"
     || lib.versionAtLeast ocaml.version "5.2" && !lib.versionAtLeast version "0.26.2"
+    || lib.versionAtLeast ocaml.version "5.3" && !lib.versionAtLeast version "0.27"
   )
   "ocamlformat ${version} is not available for OCaml ${ocaml.version}"
 
