From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.multipart_form: init at 0.6.0
Date: Wed, 05 Feb 2025 05:51:42 +0000
Message-ID: <379502.patch.135d3703bff2@nixpkgs.nixlore.dev>
In-Reply-To: <379502@nixpkgs.nixlore.dev>
References: <379502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379502/commits/135d3703bff2fe75ac7d4b6ae25b1d523c932809
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multipart_form/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multipart_form/default.nix

diff --git a/pkgs/development/ocaml-modules/multipart_form/default.nix b/pkgs/development/ocaml-modules/multipart_form/default.nix
new file mode 100644
index 000000000000..b020eb21a376
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multipart_form/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  angstrom,
+  base64,
+  bigstringaf,
+  fmt,
+  ke,
+  logs,
+  pecu,
+  prettym,
+  unstrctrd,
+  uutf,
+}:
+
+buildDunePackage rec {
+  pname = "multipart_form";
+  version = "0.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/dinosaure/multipart_form/releases/download/v${version}/multipart_form-${version}.tbz";
+    hash = "sha256-oOMpwyPP+q1BZ81a+HpooeaglUZgDxdz2MDNLygGIRY=";
+  };
+
+  propagatedBuildInputs = [
+    angstrom
+    base64
+    bigstringaf
+    fmt
+    ke
+    logs
+    pecu
+    prettym
+    unstrctrd
+    uutf
+  ];
+
+  meta = {
+    description = "Implementation of RFC7578 in OCaml";
+    homepage = "https://github.com/dinosaure/multipart_form";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5af305fb8d7f..68afc5c156bd 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1244,6 +1244,8 @@ let
 
     multicore-magic =  callPackage ../development/ocaml-modules/multicore-magic { };
 
+    multipart_form =  callPackage ../development/ocaml-modules/multipart_form { };
+
     multipart-form-data =  callPackage ../development/ocaml-modules/multipart-form-data { };
 
     mustache =  callPackage ../development/ocaml-modules/mustache { };
