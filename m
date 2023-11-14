From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 14 Nov 2023 13:27:51 +0000
Message-ID: <267454.patch.d6ba455abefc@nixpkgs.nixlore.dev>
In-Reply-To: <267454@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454/commits/d6ba455abefc179829e6da36dce31c6170c1fe98
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/compilers/elm/packages/elm-i18next-gen.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
index 52103e3e0403..3b1d06159ee4 100644
--- a/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
+++ b/pkgs/development/compilers/elm/packages/elm-i18next-gen.nix
@@ -6,7 +6,7 @@ buildNpmPackage rec {
 
   src = fetchFromGitHub {
     owner = "yonigibbs";
-    repo = pname;
+    repo = "elm-i18next-gen";
     rev = "v${version}";
     hash = "sha256-RBBTJA3sEpI5nIqhifDZGldUnVvaGK2ZeYqgvccODQ0=";
   };
@@ -14,12 +14,15 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-eXh73Wb5x/7DLJk5bcpn3EkCAj8of76DrRoCHNHdvxE=";
 
   dontNpmBuild = true;
+
+  # we can't download Elm during npm install
   npmInstallFlags = "--omit=dev";
 
   meta = with lib; {
     description = "Code generation for elm-i18next";
     homepage = "https://github.com/yonigibbs/elm-i18next-gen";
     license = licenses.mit;
+    mainProgram = "elm-i18next-gen";
     maintainers = with maintainers; [ ilyakooo0 ];
   };
 }
