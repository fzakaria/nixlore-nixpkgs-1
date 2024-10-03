From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] adolc: modernize
Date: Thu, 03 Oct 2024 01:21:59 +0000
Message-ID: <346040.patch.381b63817899@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/381b638178994bf8124959f3aa71dee3965a8193
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/adolc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/math/adolc/default.nix b/pkgs/applications/science/math/adolc/default.nix
index 1d86d28cefa9..ecc920a2f8cf 100644
--- a/pkgs/applications/science/math/adolc/default.nix
+++ b/pkgs/applications/science/math/adolc/default.nix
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
