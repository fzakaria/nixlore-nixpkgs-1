From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weidu: add darwin support
Date: Sat, 11 Jan 2025 01:13:12 +0000
Message-ID: <372808.patch.38f32ee49ef9@nixpkgs.nixlore.dev>
In-Reply-To: <372808@nixpkgs.nixlore.dev>
References: <372808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372808/commits/38f32ee49ef9cf711bb97b110fca9379063b4b37
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weidu/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weidu/package.nix b/pkgs/by-name/we/weidu/package.nix
index a8ca4c2422de..02b4b13371a5 100644
--- a/pkgs/by-name/we/weidu/package.nix
+++ b/pkgs/by-name/we/weidu/package.nix
@@ -6,7 +6,7 @@
   ocaml-ng,
   perl,
   which,
-  gnumake42,
+  fetchpatch,
 }:
 
 let
@@ -27,9 +27,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-+vkKTzFZdAzY2dL+mZ4A0PDxhTKGgs9bfArz7S6b4m4=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/WeiDUorg/weidu/commit/bb90190d8bf7d102952c07d8288a7dc6c7a3322e.patch";
+      hash = "sha256-Z4hHdMR1dYjJeERJSqlYynyPu2CvE6+XJuCr9ogDmvk=";
+    })
+  ];
+
   postPatch = ''
     substitute sample.Configuration Configuration \
       --replace /usr/bin ${lib.makeBinPath [ ocaml' ]} \
+      --replace /usr/local/bin ${lib.makeBinPath [ ocaml' ]} \
       --replace elkhound ${elkhound}/bin/elkhound
 
     mkdir -p obj/{.depend,x86_LINUX}
@@ -43,7 +51,6 @@ stdenv.mkDerivation rec {
     ocaml'
     perl
     which
-    gnumake42
   ];
 
   buildFlags = [
@@ -69,7 +76,7 @@ stdenv.mkDerivation rec {
     homepage = "https://weidu.org";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ peterhoeg ];
-    # should work fine on both Darwin and Windows
-    platforms = platforms.linux;
+    # should work fine on Windows
+    platforms = platforms.unix;
   };
 }
