From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] rPackages.Rhdf5lib: enable c++ bindings
Date: Sat, 24 Feb 2024 20:57:28 +0000
Message-ID: <291230.patch.ec2c82fa16c5@nixpkgs.nixlore.dev>
In-Reply-To: <291230@nixpkgs.nixlore.dev>
References: <291230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291230/commits/ec2c82fa16c58a6941c69befa20ddeabb04f26aa
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 108f90afd47e..91b8df078736 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1432,10 +1432,12 @@ let
       buildInputs = attrs.buildInputs ++ [ opencvGtk ];
     });
 
-    Rhdf5lib = old.Rhdf5lib.overrideAttrs (attrs: {
-      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.hdf5_1_10.dev pkgs.libaec ];
+    Rhdf5lib = let
+      hdf5 = pkgs.hdf5_1_10.overrideAttrs (attrs: {configureFlags = attrs.configureFlags ++ [ "--enable-cxx" ];});
+    in old.Rhdf5lib.overrideAttrs (attrs: {
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ hdf5.dev pkgs.libaec ];
       patches = [ ./patches/Rhdf5lib.patch ];
-      passthru.hdf5 = pkgs.hdf5;
+      passthru.hdf5 = hdf5;
     });
 
     rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
