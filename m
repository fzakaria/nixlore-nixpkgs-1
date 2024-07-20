From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] [squashme] Remove some hacks
Date: Sat, 20 Jul 2024 04:35:52 +0000
Message-ID: <328582.patch.37affb5b7636@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/37affb5b7636bec2f22f981b1b3f05ad588f3d41
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index d16e2a3f0959..fee9682685eb 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -518,22 +518,10 @@ in
     overrides = prevStage: self: super: {
       __bootstrapArchive = bootstrapArchive;
       curl = prevStage.curlReal;
-      cacert = prevStage.cacert;
       inherit (prevStage) fetchurl;
       freebsd = super.freebsd.overrideScope (
         self': super': { localesPrev = prevStage.freebsd.localesReal; }
       );
-      haskellPackages = super.haskellPackages.override {
-        overrides = (
-          self: super: {
-            digest = super.digest.overrideAttrs {
-              postPatch = ''
-                sed -E -i -e 's/ && !os\(freebsd\)//' digest.cabal
-              '';
-            };
-          }
-        );
-      };
     };
   })
 ]
