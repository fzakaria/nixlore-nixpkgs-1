From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.ohex: init at 0.2.0
Date: Fri, 11 Oct 2024 20:01:29 +0000
Message-ID: <347977.patch.26b8e6a24625@nixpkgs.nixlore.dev>
In-Reply-To: <347977@nixpkgs.nixlore.dev>
References: <347977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347977/commits/26b8e6a2462530d1c229cc344277b2453343b430
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ohex/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ohex/default.nix

diff --git a/pkgs/development/ocaml-modules/ohex/default.nix b/pkgs/development/ocaml-modules/ohex/default.nix
new file mode 100644
index 000000000000..49bf6005c686
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ohex/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  alcotest,
+}:
+
+buildDunePackage rec {
+  pname = "ohex";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/ocaml/opam-source-archives/raw/main/ohex-${version}.tar.gz";
+    hash = "sha256-prV7rbo0sAx3S2t4YtjniJEVq43uLXK8ZMsqoMzn2Ow=";
+  };
+
+  doCheck = true;
+  checkInputs = [ alcotest ];
+
+  meta = {
+    description = "Hexadecimal encoding and decoding";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index efa7e382b1c2..4892610132c4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1407,6 +1407,8 @@ let
 
     ogg = callPackage ../development/ocaml-modules/ogg { };
 
+    ohex = callPackage ../development/ocaml-modules/ohex { };
+
     ojs = callPackage ../development/ocaml-modules/gen_js_api/ojs.nix { };
 
     omd = callPackage ../development/ocaml-modules/omd { };
