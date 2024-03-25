From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/53] rPackages.Rhdf5lib: use newer hdf5
Date: Mon, 25 Mar 2024 04:18:36 +0000
Message-ID: <298837.patch.9fcadd013302@nixpkgs.nixlore.dev>
In-Reply-To: <298837@nixpkgs.nixlore.dev>
References: <298837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298837/commits/9fcadd01330247042b1d5caacc886b299b909e60
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7bfe4630b1d0..b3c340e52790 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1432,12 +1432,10 @@ let
       buildInputs = attrs.buildInputs ++ [ opencvGtk ];
     });
 
-    Rhdf5lib = let
-      hdf5 = pkgs.hdf5_1_10.overrideAttrs (attrs: {configureFlags = attrs.configureFlags ++ ["--enable-cxx"];});
-    in old.Rhdf5lib.overrideAttrs (attrs: {
-      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ hdf5.dev pkgs.libaec ];
+    Rhdf5lib = old.Rhdf5lib.overrideAttrs (attrs: {
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.hdf5.dev pkgs.libaec ];
       patches = [ ./patches/Rhdf5lib.patch ];
-      passthru.hdf5 = hdf5;
+      passthru.hdf5 = pkgs.hdf5;
     });
 
     rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
