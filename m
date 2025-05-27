From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] ocamlPackages.cohttp-lwt: add 5_3 compatibility
Date: Tue, 27 May 2025 20:10:19 +0000
Message-ID: <411517.patch.fa2728963dab@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/fa2728963dab5b8046dbb01407a0371b209a5f5a
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/lwt.nix | 5 ++++-
 pkgs/top-level/ocaml-packages.nix             | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/lwt.nix b/pkgs/development/ocaml-modules/cohttp/lwt.nix
index 65bd50e4b61e..482c00263d6d 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildDunePackage,
   cohttp,
   ipaddr,
@@ -20,11 +21,13 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     cohttp
-    ipaddr
     lwt
     logs
     sexplib0
     uri
+  ]
+  ++ lib.optionals (lib.versionAtLeast cohttp.version "6.0.0") [
+    ipaddr
   ];
 
   meta = cohttp.meta // {
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index ea041adb55c1..250a2f481fcf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -267,6 +267,8 @@ let
 
         cohttp-lwt = callPackage ../development/ocaml-modules/cohttp/lwt.nix { };
 
+        cohttp-lwt_5_3 = cohttp-lwt.override { cohttp = cohttp_5_3; };
+
         cohttp-lwt-jsoo = callPackage ../development/ocaml-modules/cohttp/lwt-jsoo.nix { };
 
         cohttp-lwt-unix = callPackage ../development/ocaml-modules/cohttp/lwt-unix.nix { };
