From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl540Packages.BioDBHTS: fix build for latest GCC
Date: Sun, 01 Jun 2025 08:58:47 +0000
Message-ID: <412878.patch.346e8ce96274@nixpkgs.nixlore.dev>
In-Reply-To: <412878@nixpkgs.nixlore.dev>
References: <412878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412878/commits/346e8ce96274914b3b23787625fbfb1018e8c27f
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove patch needed for older versions. Tests on 5.38 and 5.40.
---
 pkgs/top-level/perl-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index be26a69f82c8..800951b15d3c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2479,11 +2479,6 @@ with self;
     propagatedBuildInputs = [ BioPerl ];
     htslibStore = toString pkgs.htslib;
 
-    postPatch = ''
-      # -Wl,-rpath not recognized : replaced by -rpath=
-      sed -i 's/Wl,-rpath,/rpath=/' Build.PL
-    '';
-
     preBuild = ''
       export HTSLIB_DIR=${pkgs.htslib}
     '';
