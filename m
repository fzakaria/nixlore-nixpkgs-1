From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix loading of project-specific .Rprofile
Date: Fri, 14 Feb 2025 14:41:43 +0000
Message-ID: <382071.patch.16998dd60c93@nixpkgs.nixlore.dev>
In-Reply-To: <382071@nixpkgs.nixlore.dev>
References: <382071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382071/commits/16998dd60c935d2303fbdcfdd72373cc210d3a2b
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper-rstudio.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index 817888a7ce50..c306e83edcac 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -32,7 +32,7 @@ runCommand (rstudio.name + "-wrapper")
     # with the wrapped one, however, RStudio internally overrides
     # R_LIBS_SITE.  The below works around this by turning R_LIBS_SITE
     # into an R file (fixLibsR) which achieves the same effect, then
-    # uses R_PROFILE_USER to load this code at startup in RStudio.
+    # uses R_PROFILE to load this code at startup in RStudio.
     fixLibsR = "fix_libs.R";
   }
   (
@@ -48,7 +48,7 @@ runCommand (rstudio.name + "-wrapper")
       if rstudio.server then
         ''
           makeWrapper ${rstudio}/bin/rsession $out/bin/rsession \
-            --set R_PROFILE_USER $out/$fixLibsR --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf
+            --set R_PROFILE $out/$fixLibsR --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf
 
           makeWrapper ${rstudio}/bin/rserver $out/bin/rserver \
             --add-flags --rsession-path=$out/bin/rsession
@@ -63,7 +63,7 @@ runCommand (rstudio.name + "-wrapper")
           ''}
 
           makeWrapper ${rstudio}/bin/rstudio $out/bin/rstudio \
-            --set R_PROFILE_USER $out/$fixLibsR
+            --set R_PROFILE $out/$fixLibsR
         ''
     )
   )
