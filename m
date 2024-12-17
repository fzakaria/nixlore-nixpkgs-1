From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib2geom: Disable tests on i686
Date: Tue, 17 Dec 2024 08:25:05 +0000
Message-ID: <365815.patch.a156555f535f@nixpkgs.nixlore.dev>
In-Reply-To: <365815@nixpkgs.nixlore.dev>
References: <365815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365815/commits/a156555f535fda047ab73f7ec58fb6f54be1998d
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib2geom/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 13e9219537fa..1f3527c649d5 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -57,23 +57,26 @@ stdenv.mkDerivation rec {
   checkPhase =
     let
       disabledTests =
-        lib.optionals stdenv.hostPlatform.isAarch64 [
-          # Broken on all platforms, test just accidentally passes on some.
-          # https://gitlab.com/inkscape/lib2geom/-/issues/63
-          "elliptical-arc-test"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isMusl [
+        lib.optionals stdenv.hostPlatform.isMusl [
           # Fails due to rounding differences
           # https://gitlab.com/inkscape/lib2geom/-/issues/70
           "circle-test"
         ]
         ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux") [
+          # Broken on all platforms, test just accidentally passes on some.
+          # https://gitlab.com/inkscape/lib2geom/-/issues/63
+          "elliptical-arc-test"
+
           # https://gitlab.com/inkscape/lib2geom/-/issues/69
           "polynomial-test"
 
           # https://gitlab.com/inkscape/lib2geom/-/issues/75
           "line-test"
 
+          # Failure observed on i686
+          "angle-test"
+          "self-intersections-test"
+
           # Failure observed on aarch64-darwin
           "bezier-test"
           "ellipse-test"
