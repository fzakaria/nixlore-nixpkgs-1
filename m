From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl540Packages.SDL: fix build
Date: Sat, 17 May 2025 11:11:43 +0000
Message-ID: <407894.patch.e87581acf170@nixpkgs.nixlore.dev>
In-Reply-To: <407894@nixpkgs.nixlore.dev>
References: <407894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407894/commits/e87581acf17089df92ac22e38e18e78b4761f0fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 308a79daabcd191d1f1ba562c091facfc9b33f79)
---
 .../perl-modules/sdl-compat-bit-depth.patch      | 16 ++++++++++++++++
 pkgs/top-level/perl-packages.nix                 |  3 +++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/perl-modules/sdl-compat-bit-depth.patch

diff --git a/pkgs/development/perl-modules/sdl-compat-bit-depth.patch b/pkgs/development/perl-modules/sdl-compat-bit-depth.patch
new file mode 100644
index 000000000000..8077828f4224
--- /dev/null
+++ b/pkgs/development/perl-modules/sdl-compat-bit-depth.patch
@@ -0,0 +1,16 @@
+diff --git a/t/core_surface.t b/t/core_surface.t
+index 897536b6..03efa859 100644
+--- a/t/core_surface.t
++++ b/t/core_surface.t
+@@ -51,7 +51,10 @@ is( $image->h, 32, 'image has height' );
+ 
+ my $pixel_format = $image->format;
+ isa_ok( $pixel_format, 'SDL::PixelFormat' );
+-is( $pixel_format->BitsPerPixel,  8,   ' BitsPerPixel' );
++# the bitmap has a bitdepth of 4
++# SDL_classic could not allocate less than full bytes per pixel
++# sdl12-compat returns the actual bit depth of the image here
++is( $pixel_format->BitsPerPixel,  4,   ' BitsPerPixel' );
+ is( $pixel_format->BytesPerPixel, 1,   ' BytesPerPixel' );
+ is( $pixel_format->Rloss,         8,   ' Rloss' );
+ is( $pixel_format->Gloss,         8,   ' Gloss' );
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d0b49254e8ec..97119f7d3416 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30215,6 +30215,9 @@ with self;
     patches = [
       # https://github.com/PerlGameDev/SDL/pull/304
       ../development/perl-modules/sdl-modern-perl.patch
+      # sdl-compat correctly reports the bit depth of the test image,
+      # while SDL_classic rounded to the next byte
+      ../development/perl-modules/sdl-compat-bit-depth.patch
       (fetchpatch {
         url = "https://aur.archlinux.org/cgit/aur.git/plain/surface-xs-declare-calc-offset-earlier.diff?h=perl-sdl&id=d4b6da86d33046cde0e84fa2cd6eaccff1667cab";
         hash = "sha256-dQ2O4dO18diSAilSZrZj6II+mBuKKI3cx9fR1SJqUvo=";
