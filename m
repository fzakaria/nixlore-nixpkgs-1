From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.jsont: init at 0.1.1
Date: Sun, 06 Jul 2025 17:00:25 +0000
Message-ID: <422974.patch.835238f0437c@nixpkgs.nixlore.dev>
In-Reply-To: <422974@nixpkgs.nixlore.dev>
References: <422974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422974/commits/835238f0437c3f7add881967530934ae83012f94
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/jsont/default.nix           | 54 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/jsont/default.nix

diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
new file mode 100644
index 000000000000..9703155b11f7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/jsont/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchzip,
+  buildTopkgPackage,
+  brr,
+  bytesrw,
+  cmdliner,
+}:
+
+buildTopkgPackage rec {
+  pname = "jsont";
+  version = "0.1.1";
+
+  minimalOCamlVersion = "4.14.0";
+
+  src = fetchzip {
+    url = "https://erratique.ch/software/jsont/releases/jsont-${version}.tbz";
+    hash = "sha256-bLbTfRVz/Jzuy2LnQeTEHQGojfA34M+Xj7LODpBAVK4=";
+  };
+
+  # docs say these dependendencies are optional, but buildTopkgPackage doesn’t
+  # handle missing dependencies
+
+  buildInputs = [
+    cmdliner
+  ];
+
+  propagatedBuildInputs = [
+    brr
+    bytesrw
+  ];
+
+  meta = {
+    description = "declarative JSON data manipulation";
+    longDescription = ''
+      Jsont is an OCaml library for declarative JSON data manipulation. it
+      provides:
+
+      • Combinators for describing JSON data using the OCaml values of your
+        choice. The descriptions can be used by generic functions to decode,
+        encode, query and update JSON data without having to construct a
+        generic JSON representation
+      • A JSON codec with optional text location tracking and best-effort
+        layout preservation. The codec is compatible with effect-based
+        concurrency.
+
+      The descriptions are independent from the codec and can be used by
+      third-party processors or codecs.
+    '';
+    homepage = "https://erratique.ch/software/jsont";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5be7ecaf6532..aa6267c2c585 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -952,6 +952,8 @@ let
 
         jsonm = callPackage ../development/ocaml-modules/jsonm { };
 
+        jsont = callPackage ../development/ocaml-modules/jsont { };
+
         jsonrpc = callPackage ../development/ocaml-modules/ocaml-lsp/jsonrpc.nix { };
 
         junit = callPackage ../development/ocaml-modules/junit { };
