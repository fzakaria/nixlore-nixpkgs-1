From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Fri, 27 Dec 2024 01:55:28 +0000
Message-ID: <368376.rc1898184594@nixpkgs.nixlore.dev>
In-Reply-To: <368376@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#discussion_r1898184594
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (
>        else
>          preBuild;
>  
> +    # Add Octave's shared objects to ld library path for some packages which
> +    # need to link their C/C++/Fortran code against Octave's internals.
> +    LD_LIBRARY_PATH = lib.makeLibraryPath nativeBuildInputs';
> +

I'm a little confused about how `LD_LIBRARY_PATH` helps.

however, was able to get the build to work on darwin with this
```diff
diff --git a/pkgs/development/octave-modules/ltfat/default.nix b/pkgs/development/octave-modules/ltfat/default.nix
index 43fe020b322a..d22a78938b5a 100644
--- a/pkgs/development/octave-modules/ltfat/default.nix
+++ b/pkgs/development/octave-modules/ltfat/default.nix
@@ -9,6 +9,7 @@
   lapack,
   blas,
   portaudio,
+  octave,
   jdk,
 }:
 
@@ -21,6 +22,8 @@ buildOctavePackage rec {
     sha256 = "sha256-FMDZ8XFhLG7KDoUjtXvafekg6tSltwBaO0+//jMzJj4=";
   };
 
+  NIX_LDFLAGS = "-L${lib.getLib octave}/lib/octave/9.3.0";
+
   buildInputs = [
     fftw
     fftwSinglePrec
```

tho didn't test the plugin to see if it actually works -- there were some linker warnings.

it seems linux is building fine on master tho: https://hydra.nixos.org/build/282688853

[edit] on master octave on darwin needs https://github.com/NixOS/nixpkgs/pull/367594 to build
