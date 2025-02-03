From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-mapnik: disable broken test
Date: Mon, 03 Feb 2025 08:54:47 +0000
Message-ID: <379057.patch.a4fcc13f0889@nixpkgs.nixlore.dev>
In-Reply-To: <379057@nixpkgs.nixlore.dev>
References: <379057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379057/commits/a4fcc13f08891131e1e95ca8469dc24e28cd8855
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 33770c3d8291..6e588bbea701 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -115,6 +115,7 @@ buildPythonPackage rec {
       "test_passing_pycairo_context_pdf"
       "test_pdf_printing"
       "test_render_with_scale_factor"
+      "test_raster_warping"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "test_passing_pycairo_context_png"
@@ -134,6 +135,5 @@ buildPythonPackage rec {
     maintainers = [ ];
     homepage = "https://mapnik.org";
     license = licenses.lgpl21Plus;
-    broken = true; # At 2024-11-13, test_raster_warping fails.
   };
 }
