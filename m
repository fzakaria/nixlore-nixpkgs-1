From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.linol: 0.6 -> 0.10
Date: Thu, 17 Apr 2025 21:29:36 +0000
Message-ID: <399596.patch.cf237709aec6@nixpkgs.nixlore.dev>
In-Reply-To: <399596@nixpkgs.nixlore.dev>
References: <399596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399596/commits/cf237709aec6dad86cd299cc3b21a353c15192d1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/linol/default.nix           | 30 +++++++++++--------
 pkgs/development/ocaml-modules/linol/eio.nix  | 21 +++++++++++++
 pkgs/development/ocaml-modules/linol/lwt.nix  |  2 --
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 4 files changed, 41 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/linol/eio.nix

diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
index 3d0f513cad5b..7b41c28b9d6a 100644
--- a/pkgs/development/ocaml-modules/linol/default.nix
+++ b/pkgs/development/ocaml-modules/linol/default.nix
@@ -1,37 +1,43 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   buildDunePackage,
-  yojson,
   logs,
-  lsp,
   ppx_yojson_conv_lib,
   trace,
+  uutf,
+  yojson,
 }:
 
 buildDunePackage rec {
   pname = "linol";
-  version = "0.6";
+  version = "0.10";
 
   minimalOCamlVersion = "4.14";
 
-  src = fetchurl {
-    url = "https://github.com/c-cube/linol/releases/download/v${version}/linol-${version}.tbz";
-    hash = "sha256-MwEisPJdzZN1VRnssotvExNMYOQdffS+Y2B8ZSUDVfo=";
+  src = fetchFromGitHub {
+    owner = "c-cube";
+    repo = "linol";
+    tag = "v${version}";
+    hash = "sha256-G/5nTJd+MxPgNObKW2Hmmwn4HejQ81c3f4oVXjpNSZg=";
   };
 
   propagatedBuildInputs = [
-    yojson
     logs
-    (lsp.override { version = "1.18.0"; })
     ppx_yojson_conv_lib
     trace
+    uutf
+    yojson
   ];
 
-  meta = with lib; {
+  meta = {
     description = "LSP server library";
-    license = licenses.mit;
-    maintainers = [ maintainers.ulrikstrid ];
     homepage = "https://github.com/c-cube/linol";
+    changelog = "https://raw.githubusercontent.com/c-cube/linol/refs/tags/v${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      stepbrobd
+      ulrikstrid
+    ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/linol/eio.nix b/pkgs/development/ocaml-modules/linol/eio.nix
new file mode 100644
index 000000000000..807f6d744284
--- /dev/null
+++ b/pkgs/development/ocaml-modules/linol/eio.nix
@@ -0,0 +1,21 @@
+{
+  buildDunePackage,
+  eio,
+  linol,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "linol-eio";
+  inherit (linol) version src;
+
+  propagatedBuildInputs = [
+    eio
+    linol
+    yojson
+  ];
+
+  meta = linol.meta // {
+    description = "LSP server library (with Eio for concurrency)";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/linol/lwt.nix b/pkgs/development/ocaml-modules/linol/lwt.nix
index a8c211be0ba6..f757db90ee6e 100644
--- a/pkgs/development/ocaml-modules/linol/lwt.nix
+++ b/pkgs/development/ocaml-modules/linol/lwt.nix
@@ -1,7 +1,6 @@
 {
   buildDunePackage,
   linol,
-  jsonrpc,
   lwt,
   yojson,
 }:
@@ -12,7 +11,6 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     linol
-    jsonrpc
     lwt
     yojson
   ];
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0233f6df225a..2fe86c1dd978 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1116,6 +1116,8 @@ let
 
         linol = callPackage ../development/ocaml-modules/linol { };
 
+        linol-eio = callPackage ../development/ocaml-modules/linol/eio.nix { };
+
         linol-lwt = callPackage ../development/ocaml-modules/linol/lwt.nix { };
 
         llvm = callPackage ../development/ocaml-modules/llvm {
