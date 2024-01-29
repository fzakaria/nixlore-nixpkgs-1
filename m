From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] perlPackages.ParseWin32Registry: init at 1.1
Date: Mon, 29 Jan 2024 21:28:49 +0000
Message-ID: <284842.patch.56b667b4a7bc@nixpkgs.nixlore.dev>
In-Reply-To: <284842@nixpkgs.nixlore.dev>
References: <284842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284842/commits/56b667b4a7bc98bf219f6410bdffd1e60dab4bbf
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a563b20aad7f7c41653355ce12a691ad23453550)
---
 pkgs/by-name/re/regripper/package.nix | 10 +++++-----
 pkgs/top-level/perl-packages.nix      | 13 +++++++++++++
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
index ba1d2f741def..a8dc3d9828f7 100644
--- a/pkgs/by-name/re/regripper/package.nix
+++ b/pkgs/by-name/re/regripper/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , perl
+, perlPackages
 , runtimeShell
 }:
 
@@ -13,15 +14,14 @@ stdenv.mkDerivation rec {
     owner = "keydet89";
     repo = "RegRipper3.0";
     rev = "cee174fb6f137b14c426e97d17945ddee0d31051";
-    sha256 = "sha256-vejIRlcVjxQJpxJabJJcljODYr+lLJjYINVtAPObvkQ=";
+    hash = "sha256-vejIRlcVjxQJpxJabJJcljODYr+lLJjYINVtAPObvkQ=";
   };
 
-  buildInputs = [ perl ];
+  propagatedBuildInputs = [ perl perlPackages.ParseWin32Registry ];
 
   postPatch = ''
     substituteInPlace rip.pl rr.pl \
-      --replace \"plugins/\" \"$out/share/regripper/plugins/\"
-    substituteInPlace rip.pl rr.pl \
+      --replace \"plugins/\" \"$out/share/regripper/plugins/\" \
       --replace \"plugins\" \"$out/share/regripper/plugins\"
   '';
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     mainProgram = "regripper";
     homepage = "https://github.com/keydet89/RegRipper3.0";
     maintainers = with maintainers; [ d3vil0p3r ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = platforms.unix;
     license = licenses.mit;
   };
 }
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2305d635d2b3..4e23b3f87df2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19954,6 +19954,19 @@ with self; {
     };
   };
 
+  ParseWin32Registry = buildPerlPackage {
+    pname = "ParseWin32Registry";
+    version = "1.1";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JM/JMACFARLA/Parse-Win32Registry-1.1.tar.gz";
+      hash = "sha256-wWOyAr5q17WPSEZJT/crjJqXloPKmU5DgOmsZWTcBbo=";
+    };
+    meta = with lib; {
+      description = "Module for parsing Windows Registry files";
+      license = with licenses; [ artistic1 gpl1Only ];
+    };
+  };
+
   ParseEDID = buildPerlPackage {
     pname = "Parse-Edid";
     version = "1.0.7";
