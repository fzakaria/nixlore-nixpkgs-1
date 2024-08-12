From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.cohttp-mirage: remove at 5.3.1
Date: Mon, 12 Aug 2024 05:16:46 +0000
Message-ID: <334060.patch.d363ef10f01e@nixpkgs.nixlore.dev>
In-Reply-To: <334060@nixpkgs.nixlore.dev>
References: <334060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334060/commits/d363ef10f01ed152afc4d315e647d130828faf49
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cohttp/mirage.nix           | 25 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/cohttp/mirage.nix

diff --git a/pkgs/development/ocaml-modules/cohttp/mirage.nix b/pkgs/development/ocaml-modules/cohttp/mirage.nix
deleted file mode 100644
index 3b1c82194973..000000000000
--- a/pkgs/development/ocaml-modules/cohttp/mirage.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ buildDunePackage, cohttp, cohttp-lwt
-, mirage-flow, mirage-channel, mirage-kv
-, conduit, conduit-mirage, lwt
-, astring, magic-mime
-, ppx_sexp_conv
-}:
-
-buildDunePackage {
-  pname = "cohttp-mirage";
-
-  inherit (cohttp) version src;
-
-  duneVersion = "3";
-
-  nativeBuildInputs = [ ppx_sexp_conv ];
-
-  propagatedBuildInputs = [
-    mirage-flow mirage-channel conduit conduit-mirage mirage-kv
-    lwt cohttp cohttp-lwt astring magic-mime
-  ];
-
-  meta = cohttp.meta // {
-    description = "CoHTTP implementation for the MirageOS unikernel";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a4124e665121..caf3856f2f19 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -225,8 +225,6 @@ let
 
     cohttp-lwt-unix = callPackage ../development/ocaml-modules/cohttp/lwt-unix.nix { };
 
-    cohttp-mirage = callPackage ../development/ocaml-modules/cohttp/mirage.nix { };
-
     cohttp-top = callPackage ../development/ocaml-modules/cohttp/top.nix { };
 
     coin =  callPackage ../development/ocaml-modules/coin { };
