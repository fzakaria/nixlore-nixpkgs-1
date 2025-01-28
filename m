From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mustache: 3.1.0 -> 3.3.0, ocamlPackages.mustache-cli: init at 3.3.0 Changelog: https://github.com/rgrinberg/ocaml-mustache/releases/tag/v3.3.0 Diff: https://github.com/rgrinberg/ocaml-mustache/compare/v3.1.0...v3.3.0
Date: Tue, 28 Jan 2025 14:56:45 +0000
Message-ID: <377574.patch.9d88c200bb53@nixpkgs.nixlore.dev>
In-Reply-To: <377574@nixpkgs.nixlore.dev>
References: <377574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377574/commits/9d88c200bb531f319aba317155fab6368895c6ee
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mustache-ocaml/package.nix    | 45 +++++++++++++++++++
 .../ocaml-modules/mustache/base.nix           | 26 +++++++++++
 .../ocaml-modules/mustache/default.nix        | 42 ++++++++---------
 3 files changed, 92 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/mu/mustache-ocaml/package.nix
 create mode 100644 pkgs/development/ocaml-modules/mustache/base.nix

diff --git a/pkgs/by-name/mu/mustache-ocaml/package.nix b/pkgs/by-name/mu/mustache-ocaml/package.nix
new file mode 100644
index 000000000000..c8b0f9ab222c
--- /dev/null
+++ b/pkgs/by-name/mu/mustache-ocaml/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  ocamlPackages,
+  fetchFromGitHub,
+}:
+
+let
+  mustache = import ../../../development/ocaml-modules/mustache/base.nix {
+    inherit
+      fetchFromGitHub
+      ;
+    buildDunePackage = ocamlPackages.buildDunePackage;
+    menhirLib = ocamlPackages.menhirLib;
+    ezjsonm = ocamlPackages.ezjsonm;
+    ounit = ocamlPackages.ounit;
+    doCheck = false; # tests need to mustache-cli, but it's recursive
+    nativeBuildInputs = [
+      ocamlPackages.menhir
+    ];
+  };
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "mustache-cli";
+  inherit (mustache) version src;
+
+  propagatedBuildInputs = with ocamlPackages; [
+    cmdliner
+    jsonm
+    mustache
+  ];
+
+  doCheck = true;
+  checkInputs = with ocamlPackages; [
+    ezjsonm
+    ounit2
+  ];
+
+  meta = {
+    description = "CLI for Mustache logic-less templates";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+    inherit (src.meta) homepage;
+    mainProgram = "mustache-ocaml";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mustache/base.nix b/pkgs/development/ocaml-modules/mustache/base.nix
new file mode 100644
index 000000000000..e328b6343395
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mustache/base.nix
@@ -0,0 +1,26 @@
+{
+  buildDunePackage,
+  fetchFromGitHub,
+  menhirLib,
+  ezjsonm,
+  ounit,
+  doCheck ? true,
+  nativeBuildInputs ? [ ],
+}:
+buildDunePackage rec {
+  pname = "mustache";
+  version = "3.3.0";
+  src = fetchFromGitHub {
+    owner = "rgrinberg";
+    repo = "ocaml-mustache";
+    tag = "v${version}";
+    hash = "sha256-7rdp7nrjc25/Nuj/cf78qxS3Qy4ufaNcKjSnYh4Ri8U=";
+  };
+
+  inherit nativeBuildInputs;
+  buildInputs = [ ezjsonm ];
+  propagatedBuildInputs = [ menhirLib ];
+
+  inherit doCheck;
+  checkInputs = [ ounit ];
+}
diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
index cefb4d3c1b77..63a40e747c47 100644
--- a/pkgs/development/ocaml-modules/mustache/default.nix
+++ b/pkgs/development/ocaml-modules/mustache/default.nix
@@ -2,34 +2,34 @@
   lib,
   buildDunePackage,
   fetchFromGitHub,
-  ezjsonm,
   menhir,
   menhirLib,
   ounit,
+  ezjsonm,
+  mustache-cli,
 }:
-
-buildDunePackage rec {
-  pname = "mustache";
-  version = "3.1.0";
-  duneVersion = "3";
-  src = fetchFromGitHub {
-    owner = "rgrinberg";
-    repo = "ocaml-mustache";
-    rev = "v${version}";
-    sha256 = "19v8rk8d8lkfm2rmhdawfgadji6wa267ir5dprh4w9l1sfj8a1py";
-  };
-
-  nativeBuildInputs = [ menhir ];
-  buildInputs = [ ezjsonm ];
-  propagatedBuildInputs = [ menhirLib ];
-
+import ./base.nix {
+  inherit
+    buildDunePackage
+    fetchFromGitHub
+    menhirLib
+    ezjsonm
+    ounit
+    ;
   doCheck = true;
-  checkInputs = [ ounit ];
-
+  nativeBuildInputs = [
+    menhir
+    mustache-cli
+  ];
+}
+// {
   meta = {
     description = "Mustache logic-less templates in OCaml";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-    inherit (src.meta) homepage;
+    maintainers = with lib.maintainers; [
+      vbgl
+      momeemt
+    ];
+    homepage = "https://github.com/rgrinberg/ocaml-mustache";
   };
 }
