From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] agdaPackages.generics: fix build
Date: Thu, 10 Jul 2025 23:14:41 +0000
Message-ID: <424180.patch.5be62c29be1d@nixpkgs.nixlore.dev>
In-Reply-To: <424180@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180/commits/5be62c29be1d8b17629fafcdc5a87a0768e006b6
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/generics/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/agda/generics/default.nix b/pkgs/development/libraries/agda/generics/default.nix
index 71219e334612..18ba2c19b349 100644
--- a/pkgs/development/libraries/agda/generics/default.nix
+++ b/pkgs/development/libraries/agda/generics/default.nix
@@ -20,6 +20,11 @@ mkDerivation rec {
     standard-library
   ];
 
+  # Agda expects a single .agda-lib file.
+  preBuild = ''
+    rm tests.agda-lib
+  '';
+
   # everythingFile = "./README.agda";
 
   meta = with lib; {
