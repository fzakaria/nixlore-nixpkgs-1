From: "Alvin Meltsov" <33635216+allumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert --set to --prefix to enable custom R and Python locations
Date: Sat, 14 Jun 2025 12:00:30 +0000
Message-ID: <416670.patch.e4e42723e8fe@nixpkgs.nixlore.dev>
In-Reply-To: <416670@nixpkgs.nixlore.dev>
References: <416670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416670/commits/e4e42723e8fe4bf7ca50031b11f2ff5fabcb98c6
X-GitHub-Login: allumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using renv or conda environments, it is recommended in the Quarto manual to specify custom locations to binaries with the QUARTO_[PYTHON|R] variables. Using --set does not allow for users to modify these environment variables while --prefix does. See also discussion at https://github.com/quarto-dev/quarto-cli/discussions/12506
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
