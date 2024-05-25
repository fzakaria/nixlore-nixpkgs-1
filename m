From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mni_autoreg: 2022-05-20 -> 2023-05-26
Date: Sat, 25 May 2024 21:39:53 +0000
Message-ID: <314688.patch.f59862f63b7a@nixpkgs.nixlore.dev>
In-Reply-To: <314688@nixpkgs.nixlore.dev>
References: <314688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314688/commits/f59862f63b7a168090cded03e9f409adb868afe5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mni_autoreg/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/mni_autoreg/default.nix b/pkgs/applications/science/biology/mni_autoreg/default.nix
index 29ab02ee3139..5237545b1abf 100644
--- a/pkgs/applications/science/biology/mni_autoreg/default.nix
+++ b/pkgs/applications/science/biology/mni_autoreg/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mni_autoreg";
-  version = "unstable-2022-05-20";
+  version = "unstable-2023-05-26";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = pname;
-    rev = "be7bd25bf7776974e0f2c1d90b6e7f8ccc0c8874";
-    sha256 = "sGMZbCrdV6yAOgGiqvBFOUr6pGlTCqwy8yNrPxMoKco=";
+    rev = "2959ac5d345084f8480fb195a58c99c702aa7ff3";
+    hash = "sha256-T7pvG1B649sSpOeLl2KizDPX3VVut8nHZ2QwgjcrFrQ=";
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     for prog in autocrop mritoself mritotal xfmtool; do
-      echo $out/bin/$prog
       wrapProgram $out/bin/$prog --prefix PERL5LIB : $PERL5LIB;
     done
   '';
