From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snis: 2024-08-02 -> 1.0.2
Date: Thu, 27 Feb 2025 20:48:16 +0000
Message-ID: <385640.patch.153d1982b461@nixpkgs.nixlore.dev>
In-Reply-To: <385640@nixpkgs.nixlore.dev>
References: <385640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385640/commits/153d1982b4614c077f0fcee93c24d29da06aa397
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis-assets/manifest.txt   |  1 -
 pkgs/by-name/sn/snis-unwrapped/package.nix | 24 ++++++++++++++--------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sn/snis-assets/manifest.txt b/pkgs/by-name/sn/snis-assets/manifest.txt
index 03ea9c02d74b..103d2dd231b1 100644
--- a/pkgs/by-name/sn/snis-assets/manifest.txt
+++ b/pkgs/by-name/sn/snis-assets/manifest.txt
@@ -702,7 +702,6 @@ TgpAlop/PjMQZ0tdVIyYM2EkFWdvWIgxg2TMsif9wTg=  share/snis/sounds/slider-noise.ogg
 D7nFmIgGwYBCdTFVxoUUnO26gyZVxO58GLxSpsOlgeA=  share/snis/sounds/atlas_rocket_sample.ogg
 wrQ8oxfGgi2CU94MxsvjH4XUvnHA2F+FqI7S4ikTTH0=  share/snis/sounds/robot-remove-component.ogg
 ErOZM6hPxAiQ0quCZ/qsdMx47hI9iaqrMTHWpeuM4Kk=  share/snis/sounds/ui18.ogg
-AbpHGcgLb+kRsJGnwFEktk7uzpZOCcBY74+YBdrKVGs=  share/snis/sounds/.gitignore
 HFw3Y9tECsE4EIgO3EpxW0LAQb6IqKmEZmwWsJQqzHw=  share/snis/sounds/crewmember-has-joined.ogg
 stbsVMZbvmUXpN/UaaGiSv40poGPmIenbP9kW/jHUqk=  share/snis/sounds/spacemonster_slap.ogg
 AcO73sTqhfaKsDrq4sW+n3j/jaUzmPWyoNtjeAoNmC0=  share/snis/sounds/ui5.ogg
diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index 07ae89fa3c04..8c955e2d84ff 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -8,7 +8,8 @@
   libbsd,
   libpng,
   libvorbis,
-  SDL2,
+  libX11,
+  sdl2-compat,
   makeWrapper,
   lua5_2,
   glew,
@@ -20,17 +21,19 @@
   libopus,
   openscad,
   libxcrypt-legacy,
+  curlMinimal,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
-  pname = "snis_launcher";
-  version = "2024-08-02";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "snis";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "smcameron";
     repo = "space-nerds-in-space";
-    rev = "1dadfca31513561cf95f1229af34341bd1a1bb2a";
-    sha256 = "sha256-Qi4lbq1rsayMdRWMAF44K2DNtlZxNUyjnO6kXCW5QhA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K7sZUBsR+sd7fUzDnK7C/9Q8+A2XPqUg3llyxdOo/RQ=";
   };
 
   enableParallelBuilding = true;
@@ -59,7 +62,8 @@ stdenv.mkDerivation {
     libbsd
     libpng
     libvorbis
-    SDL2
+    libX11
+    sdl2-compat
     lua5_2
     glew
     openssl
@@ -68,6 +72,7 @@ stdenv.mkDerivation {
     alsa-utils
     libopus
     libxcrypt-legacy
+    curlMinimal
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -76,11 +81,14 @@ stdenv.mkDerivation {
     "models"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Space Nerds In Space, a multi-player spaceship bridge simulator";
     homepage = "https://smcameron.github.io/space-nerds-in-space/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ alyaeanyx ];
     platforms = platforms.linux;
+    mainProgram = "snis_launcher";
   };
-}
+})
