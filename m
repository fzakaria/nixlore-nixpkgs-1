From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.qcheck:_0.21.2_=E2=86=92_0.22?=
Date: Thu, 25 Jul 2024 05:25:30 +0000
Message-ID: <329825.patch.2195bbad4ddf@nixpkgs.nixlore.dev>
In-Reply-To: <329825@nixpkgs.nixlore.dev>
References: <329825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329825/commits/2195bbad4ddff3a11709f7a4027c77997ba70919
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/qcheck/bytes.patch          | 36 -------------------
 .../development/ocaml-modules/qcheck/core.nix |  6 ++--
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/qcheck/bytes.patch

diff --git a/pkgs/development/ocaml-modules/qcheck/bytes.patch b/pkgs/development/ocaml-modules/qcheck/bytes.patch
deleted file mode 100644
index 7e5e5f2efedc..000000000000
--- a/pkgs/development/ocaml-modules/qcheck/bytes.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/src/alcotest/dune b/src/alcotest/dune
-index 220a8b3..df1ffe0 100644
---- a/src/alcotest/dune
-+++ b/src/alcotest/dune
-@@ -3,6 +3,6 @@
-   (name qcheck_alcotest)
-   (public_name qcheck-alcotest)
-   (wrapped false)
--  (libraries unix bytes qcheck-core qcheck-core.runner alcotest)
-+  (libraries unix qcheck-core qcheck-core.runner alcotest)
-   (flags :standard -w +a-4-42-44-48-50-58-32-60@8 -safe-string)
-   )
-diff --git a/src/core/dune b/src/core/dune
-index ad0939f..42dc8ac 100644
---- a/src/core/dune
-+++ b/src/core/dune
-@@ -3,6 +3,6 @@
-   (name qcheck_core)
-   (public_name qcheck-core)
-   (wrapped false)
--  (libraries unix bytes)
-+  (libraries unix)
-   (flags :standard -w +a-4-42-44-48-50-58-32-60@8 -safe-string)
-   )
-diff --git a/src/ounit/dune b/src/ounit/dune
-index 2fadb7a..41f8d4b 100644
---- a/src/ounit/dune
-+++ b/src/ounit/dune
-@@ -3,6 +3,6 @@
-   (name qcheck_ounit)
-   (public_name qcheck-ounit)
-   (wrapped false)
--  (libraries unix bytes qcheck-core qcheck-core.runner ounit2)
-+  (libraries unix qcheck-core qcheck-core.runner ounit2)
-   (flags :standard -w +a-4-42-44-48-50-58-32-60@8 -safe-string)
-   )
diff --git a/pkgs/development/ocaml-modules/qcheck/core.nix b/pkgs/development/ocaml-modules/qcheck/core.nix
index a688e9e595ec..9817bedafff1 100644
--- a/pkgs/development/ocaml-modules/qcheck/core.nix
+++ b/pkgs/development/ocaml-modules/qcheck/core.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "qcheck-core";
-  version = "0.21.2";
+  version = "0.22";
 
   minimalOCamlVersion = "4.08";
 
@@ -10,11 +10,9 @@ buildDunePackage rec {
     owner = "c-cube";
     repo = "qcheck";
     rev = "v${version}";
-    hash = "sha256-a+sjpvpQZbXjQgyx69hhVAmRCfDMMhFlg965dK5UN6Q=";
+    hash = "sha256-JXnrfce/V7Bdu8uH98ZJCLjIHZoONiQ02ltFx6Fbvhg=";
   };
 
-  patches = [ ./bytes.patch ];
-
   meta = {
     description = "Core qcheck library";
     homepage = "https://c-cube.github.io/qcheck/";
