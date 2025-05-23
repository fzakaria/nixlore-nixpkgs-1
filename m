From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.lwt=5Fppx:_2.1.0_=E2=86=92_5.9.1?=
Date: Fri, 23 May 2025 19:55:54 +0000
Message-ID: <410289.patch.eb5700bf2938@nixpkgs.nixlore.dev>
In-Reply-To: <410289@nixpkgs.nixlore.dev>
References: <410289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410289/commits/eb5700bf293891d436d426d9c94eb92c4f9ab1e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d74bf610d5f8c8fc301a562d28be866e654f63e)
---
 pkgs/development/ocaml-modules/lwt/ppx.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt/ppx.nix b/pkgs/development/ocaml-modules/lwt/ppx.nix
index be2e32220c8b..fd7fbf0cc6bf 100644
--- a/pkgs/development/ocaml-modules/lwt/ppx.nix
+++ b/pkgs/development/ocaml-modules/lwt/ppx.nix
@@ -7,24 +7,7 @@
 
 buildDunePackage {
   pname = "lwt_ppx";
-  version = "2.1.0";
-  duneVersion = "3";
-
-  minimalOCamlVersion = "4.04";
-
-  # `lwt_ppx` has a different release cycle than Lwt, but it's included in
-  # one of its release bundles.
-  # Because there could exist an Lwt release _without_ a `lwt_ppx` release,
-  # this `src` field doesn't inherit from the Lwt derivation.
-  #
-  # This is particularly useful for overriding Lwt without breaking `lwt_ppx`,
-  # as new Lwt releases may contain broken `lwt_ppx` code.
-  src = fetchFromGitHub {
-    owner = "ocsigen";
-    repo = "lwt";
-    rev = "5.6.0";
-    hash = "sha256-DLQupCkZ14kOuSQatbb7j07I+jvvDCKpdlaR3rijT4s=";
-  };
+  inherit (lwt) version src;
 
   propagatedBuildInputs = [
     lwt
