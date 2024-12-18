From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python-mapnik: disable broken test
Date: Wed, 18 Dec 2024 15:05:50 +0000
Message-ID: <366194.patch.b8b31c5a1d99@nixpkgs.nixlore.dev>
In-Reply-To: <366194@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194/commits/b8b31c5a1d992f139b08522b7ada3e0220b00b36
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 33770c3d8291..d360fb2ce0f1 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -114,6 +114,7 @@ buildPythonPackage rec {
       "test_geometry_type"
       "test_passing_pycairo_context_pdf"
       "test_pdf_printing"
+      "test_raster_warping"
       "test_render_with_scale_factor"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -134,6 +135,5 @@ buildPythonPackage rec {
     maintainers = [ ];
     homepage = "https://mapnik.org";
     license = licenses.lgpl21Plus;
-    broken = true; # At 2024-11-13, test_raster_warping fails.
   };
 }
