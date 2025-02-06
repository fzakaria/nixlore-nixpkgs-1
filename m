From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.postgresql:_5.0.0_=E2=86=92_5.1.3?=
Date: Thu, 06 Feb 2025 16:07:58 +0000
Message-ID: <379857.patch.47208e2490fe@nixpkgs.nixlore.dev>
In-Reply-To: <379857@nixpkgs.nixlore.dev>
References: <379857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379857/commits/47208e2490fef4337a6dcbfccb7d0b1cfe8cc962
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/postgresql/default.nix       | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index ab78b3f524a6..817bffd50b59 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -1,26 +1,24 @@
-{ lib, fetchFromGitHub, buildDunePackage, dune-configurator, libpq }:
+{ lib, fetchurl, buildDunePackage, pkg-config, dune-configurator, libpq }:
 
 buildDunePackage rec {
   pname = "postgresql";
-  version = "5.0.0";
+  version = "5.1.3";
 
-  useDune2 = true;
+  minimalOCamlVersion = "4.12";
 
-  minimalOCamlVersion = "4.08";
-
-  src = fetchFromGitHub {
-    owner = "mmottl";
-    repo = "postgresql-ocaml";
-    rev = version;
-    sha256 = "1i4pnh2v00i0s7s9pcwz1x6s4xcd77d08gjjkvy0fmda6mqq6ghn";
+  src = fetchurl {
+    url = "https://github.com/mmottl/postgresql-ocaml/releases/download/${version}/postgresql-${version}.tbz";
+    hash = "sha256-RipVP8mj+tYwO8LrVASvVc36ZAJYjMI4x6Uj5J50Eww=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ libpq ];
 
   meta = {
     description = "Bindings to the PostgreSQL library";
     license = lib.licenses.lgpl21Plus;
+    changelog = "https://raw.githubusercontent.com/mmottl/postgresql-ocaml/refs/tags/${version}/CHANGES.md";
     maintainers = with lib.maintainers; [ bcc32 ];
     homepage = "https://mmottl.github.io/postgresql-ocaml";
   };
