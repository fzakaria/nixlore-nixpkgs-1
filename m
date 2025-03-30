From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] octavePackages.fits: mark as broken
Date: Sun, 30 Mar 2025 01:13:47 +0000
Message-ID: <394495.patch.ec9199138075@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495/commits/ec91991380754fdff0072eaf8849980f9f437b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/fits/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/octave-modules/fits/default.nix b/pkgs/development/octave-modules/fits/default.nix
index 575567023941..bc5b9d3874ba 100644
--- a/pkgs/development/octave-modules/fits/default.nix
+++ b/pkgs/development/octave-modules/fits/default.nix
@@ -38,5 +38,7 @@ buildOctavePackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ KarlJoad ];
     description = "Functions for reading, and writing FITS (Flexible Image Transport System) files using cfitsio";
+    # Hasn't been updated since 2015, and fails to build with octave >= 10.1.0
+    broken = true;
   };
 }
