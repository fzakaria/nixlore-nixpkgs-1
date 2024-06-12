From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] rPackages.heck: fixed build
Date: Wed, 12 Jun 2024 21:27:32 +0000
Message-ID: <319388.patch.607240ec3df6@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/607240ec3df61ea03d80bb0fb730ff4ece37111b
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 619b2d711bfc..387fff296c88 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -386,6 +386,7 @@ let
     leidenAlg = [ pkgs.gmp.dev ];
     Libra = [ pkgs.gsl ];
     libstable4u = [ pkgs.gsl ];
+    heck = [ pkgs.cargo ];
     LOMAR = [ pkgs.gmp.dev ];
     littler = [ pkgs.libdeflate ];
     lpsymphony = with pkgs; [ pkg-config gfortran gettext ];
@@ -1189,6 +1190,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    heck = old.heck.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
    surtvep = old.surtvep.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
