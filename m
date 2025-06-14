From: "Alvin Meltsov" <33635216+allumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert --set to --prefix to enable custom R and Python locations
Date: Sat, 14 Jun 2025 12:11:58 +0000
Message-ID: <416671.patch.15f96b9710ae@nixpkgs.nixlore.dev>
In-Reply-To: <416671@nixpkgs.nixlore.dev>
References: <416671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416671/commits/15f96b9710aefe899d1c889e3f09723340998a34
X-GitHub-Login: allumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index aa0eb6dae381..6949ba07cb30 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -63,8 +63,8 @@ stdenv.mkDerivation (final: {
       --set QUARTO_ESBUILD ${lib.getExe esbuild} \
       --set QUARTO_DART_SASS ${lib.getExe dart-sass} \
       --set QUARTO_TYPST ${lib.getExe typst} \
-      ${lib.optionalString (rWrapper != null) "--set QUARTO_R ${rWithPackages}/bin/R"} \
-      ${lib.optionalString (python3 != null) "--set QUARTO_PYTHON ${pythonWithPackages}/bin/python3"}
+      ${lib.optionalString (rWrapper != null) "--prefix QUARTO_R : ${rWithPackages}/bin/R"} \
+      ${lib.optionalString (python3 != null) "--prefix QUARTO_PYTHON : ${pythonWithPackages}/bin/python3"}
   '';
 
   installPhase = ''
