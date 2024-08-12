From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.mirage-console-unix: remove at 5.1.0
Date: Mon, 12 Aug 2024 05:16:48 +0000
Message-ID: <334060.patch.46f61ea11a88@nixpkgs.nixlore.dev>
In-Reply-To: <334060@nixpkgs.nixlore.dev>
References: <334060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334060/commits/46f61ea11a885e88810e3a4318134ed7d8771ef1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-console/unix.nix     | 19 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 21 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-console/unix.nix

diff --git a/pkgs/development/ocaml-modules/mirage-console/unix.nix b/pkgs/development/ocaml-modules/mirage-console/unix.nix
deleted file mode 100644
index 341df7927ed3..000000000000
--- a/pkgs/development/ocaml-modules/mirage-console/unix.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ buildDunePackage, mirage-console, cstruct, cstruct-lwt }:
-
-buildDunePackage {
-  pname = "mirage-console-unix";
-
-  inherit (mirage-console) version src;
-
-  duneVersion = "3";
-
-  propagatedBuildInputs = [
-    mirage-console
-    cstruct
-    cstruct-lwt
-  ];
-
-  meta = mirage-console.meta // {
-    description = "Implementation of Mirage consoles for Unix";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 27250510a45c..8fb8986dd9b0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1123,8 +1123,6 @@ let
 
     mirage-console = callPackage ../development/ocaml-modules/mirage-console { };
 
-    mirage-console-unix = callPackage ../development/ocaml-modules/mirage-console/unix.nix { };
-
     mirage-crypto = callPackage ../development/ocaml-modules/mirage-crypto { };
 
     mirage-crypto-ec = callPackage ../development/ocaml-modules/mirage-crypto/ec.nix { };
