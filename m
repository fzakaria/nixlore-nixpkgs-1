From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sat, 07 Jun 2025 20:35:06 +0000
Message-ID: <411718.c2952990934@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2952990934
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

The `buildPhase` of `buildOctavePackage` just uses `octave` to build the add-on package (compiling C/C++/Fortran) and copying `.m` files to their final location, before `tar`-ing them up into Octave's preferred installation format, giving us the output tarball we get in `$out`.

> Do you think it would be possible to use add (by default) a checkPhase that would check that would run a pkg install?

That would be possible, but like I said earlier in this thread, performing a `pkg install` does not actually reveal any useful information. The `pkg install` step literally just un-tar's the `octavePackages` `$out` tarball and copies the contents. If we *did* do this, then we would either see:
  1. Fail before the `pkg install` because the code that needs compilation (C/C++/Fortran) cannot be compiled. CI would catch this.
  2. Fail after the `pkg install` because there are errors in the compiled artifact or the interpreted Octave/Matlab code. Nix would *not* catch this, and this is the one we face more often than not.

Ideally, if we added a `checkPhase` to `buildOctavePackage`, we would have it not only install the package, but also run `pkg test`. That what I would have liked to do. I don't immediately see a reason why such a `checkPhase` could not exist, but it gets quite complicated quite quickly. The tricky part lies in building the environment where Octave can find these external add-ons so that we can invoke Octave's `pkg install` or `pkg test`.

To have the `checkPhase` run `pkg install` and `pkg test`, we have to do the same work as when someone uses `octave.withPackages`. If you take a look at `octave/build-env.nix` and `octave/wrap.sh` for this, we have to do a bunch of work to tell Octave _where_ to install the requested package and how to find the installed package. Roughly, we have to do this:
  1. Wrap Octave so that `OCTAVE_SITE_INITFILE` points to something we can control.
  2. Use the list of 3rd party `octavePackages` provided in the `withPackages` list and install them, putting them in a well-known location. This is what creates a package list that we point to with the init-file in the next step.
  3. Create the site init-file that points to the list of locally installed packages. Octave makes the distinction between globally and locally installed packages, where globally-installed ones are installed by the system administrator. We only ever do local installations, since those can be overridden with the init file.
 
Most of that work is to work around the (frankly) baroque package setup that Octave uses. Octave has no environment variables to specify where packages are located.
