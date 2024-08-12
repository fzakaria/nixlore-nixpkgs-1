From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.mirage-channel: remove at 4.1.0
Date: Mon, 12 Aug 2024 05:16:47 +0000
Message-ID: <334060.patch.05672b40bbf3@nixpkgs.nixlore.dev>
In-Reply-To: <334060@nixpkgs.nixlore.dev>
References: <334060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334060/commits/05672b40bbf3d9dc4982a05f319c0b0506bf8f1b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-channel/default.nix  | 29 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-channel/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-channel/default.nix b/pkgs/development/ocaml-modules/mirage-channel/default.nix
deleted file mode 100644
index 74ff38f9a70a..000000000000
--- a/pkgs/development/ocaml-modules/mirage-channel/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, fetchurl, buildDunePackage
-, cstruct, logs, lwt, mirage-flow
-, alcotest, mirage-flow-combinators
-}:
-
-buildDunePackage rec {
-  pname = "mirage-channel";
-  version = "4.1.0";
-
-  minimalOCamlVersion = "4.07";
-  duneVersion = "3";
-
-  src = fetchurl {
-    url = "https://github.com/mirage/mirage-channel/releases/download/v${version}/mirage-channel-${version}.tbz";
-    hash = "sha256-sBdoUdTd9ZeNcHK0IBGBeOYDDqULM7EYX+Pz2f2nIQA=";
-  };
-
-  propagatedBuildInputs = [ cstruct logs lwt mirage-flow ];
-
-  doCheck = true;
-  checkInputs = [ alcotest mirage-flow-combinators ];
-
-  meta = {
-    description = "Buffered channels for MirageOS FLOW types";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.vbgl ];
-    homepage = "https://github.com/mirage/mirage-channel";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index caf3856f2f19..27250510a45c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1115,8 +1115,6 @@ let
 
     mirage-bootvar-xen = callPackage ../development/ocaml-modules/mirage-bootvar-xen { };
 
-    mirage-channel = callPackage ../development/ocaml-modules/mirage-channel { };
-
     mirage-clock = callPackage ../development/ocaml-modules/mirage-clock { };
 
     mirage-clock-solo5 = callPackage ../development/ocaml-modules/mirage-clock/solo5.nix { };
