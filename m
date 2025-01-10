From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: add support for julia
Date: Fri, 10 Jan 2025 12:28:23 +0000
Message-ID: <372634.patch.0270bffdd780@nixpkgs.nixlore.dev>
In-Reply-To: <372634@nixpkgs.nixlore.dev>
References: <372634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372634/commits/0270bffdd78078f4293e51fdcca925d129a5cbe4
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index 80f70bb7669a..a61b908c889e 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -15,6 +15,8 @@
 , quarto
 , extraPythonPackages ? ps: []
 , sysctl
+, julia
+, extraJuliaPackages ? []
 }:
 stdenv.mkDerivation (final: {
   pname = "quarto";
@@ -43,7 +45,8 @@ stdenv.mkDerivation (final: {
       --prefix QUARTO_DART_SASS : ${lib.getExe dart-sass} \
       --prefix QUARTO_TYPST : ${lib.getExe typst} \
       ${lib.optionalString (rWrapper != null) "--prefix QUARTO_R : ${rWrapper.override { packages = [ rPackages.rmarkdown ] ++ extraRPackages; }}/bin/R"} \
-      ${lib.optionalString (python3 != null) "--prefix QUARTO_PYTHON : ${python3.withPackages (ps: with ps; [ jupyter ipython ] ++ (extraPythonPackages ps))}/bin/python3"}
+      ${lib.optionalString (python3 != null) "--prefix QUARTO_PYTHON : ${python3.withPackages (ps: with ps; [ jupyter ipython ] ++ (extraPythonPackages ps))}/bin/python3"} \
+      ${lib.optionalString (julia != null) "--prefix QUARTO_JULIA : ${julia.withPackages ([ "QuartoNotebookRunner" ] ++ extraJuliaPackages)}/bin/julia"}
   '';
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1a3db79f56..b1f6ffb9e56b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10435,7 +10435,7 @@ with pkgs;
 
   quarto = callPackage ../development/libraries/quarto { };
 
-  quartoMinimal = callPackage ../development/libraries/quarto { rWrapper = null; python3 = null; };
+  quartoMinimal = callPackage ../development/libraries/quarto { rWrapper = null; python3 = null; julia = null; };
 
   qt5 = recurseIntoAttrs (makeOverridable
     (import ../development/libraries/qt-5/5.15) {
