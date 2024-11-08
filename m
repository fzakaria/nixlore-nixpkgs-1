From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adolc: modernize
Date: Fri, 08 Nov 2024 23:55:52 +0000
Message-ID: <354642.patch.5186ad13f487@nixpkgs.nixlore.dev>
In-Reply-To: <354642@nixpkgs.nixlore.dev>
References: <354642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354642/commits/5186ad13f48703d20c37583791b8afb42a03331f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adolc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index 1d86d28cefa9..ecc920a2f8cf 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adolc";
   version = "2.7.2";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "ADOL-C";
-    sha256 = "1w0x0p32r1amfmh2lyx33j4cb5bpkwjr5z0ll43zi5wf5gsvckd1";
-    rev = "releases/${version}";
+    rev = "refs/tags/releases/${finalAttrs.version}";
+    hash = "sha256-oU229SuOl/gHoRT8kiWfd5XFiByjeypgdVWFLMYFHfA=";
   };
 
   configureFlags = [ "--with-openmp-flag=-fopenmp" ];
@@ -23,4 +23,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.bzizou ];
     license = licenses.gpl2Plus;
   };
-}
+})
