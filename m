From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weidu: add mainProgram and minor cleanups
Date: Tue, 01 Jul 2025 07:59:19 +0000
Message-ID: <421419.patch.bc47c1d38d72@nixpkgs.nixlore.dev>
In-Reply-To: <421419@nixpkgs.nixlore.dev>
References: <421419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421419/commits/bc47c1d38d72738d6784261506bddbf62e571f25
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weidu/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/weidu/package.nix b/pkgs/by-name/we/weidu/package.nix
index 984eb273f24f..aa051d0fa7d2 100644
--- a/pkgs/by-name/we/weidu/package.nix
+++ b/pkgs/by-name/we/weidu/package.nix
@@ -10,8 +10,8 @@
 }:
 
 let
-  # 1. Needs ocaml >= 4.04 and <= 4.11 (patched against 4.14)
-  # 2. ocaml 4.10 defaults to safe (immutable) strings so we need a version with
+  # 1. Needs ocaml >= 4.04 and <= 4.11 but works with 4.14 when patched
+  # 2. ocaml 4.10+ defaults to safe (immutable) strings so we need a version with
   #    that disabled as weidu is strongly dependent on mutable strings
   ocaml' = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
 
@@ -36,9 +36,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substitute sample.Configuration Configuration \
-      --replace /usr/bin ${lib.makeBinPath [ ocaml' ]} \
-      --replace /usr/local/bin ${lib.makeBinPath [ ocaml' ]} \
-      --replace elkhound ${elkhound}/bin/elkhound
+      --replace-fail /usr/bin ${lib.makeBinPath [ ocaml' ]} \
+      --replace-fail /usr/local/bin ${lib.makeBinPath [ ocaml' ]} \
+      --replace-fail elkhound ${lib.getExe elkhound}
 
     mkdir -p obj/{.depend,x86_LINUX}
 
@@ -78,5 +78,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ peterhoeg ];
     # should work fine on Windows
     platforms = platforms.unix;
+    mainProgram = "weidu";
   };
 }
