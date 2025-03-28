From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 14:35:44 +0000
Message-ID: <393480.c2761555851@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761555851
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try with you a bit more. Don't worry if this seems overwhelming! I'm sharing it as a learning resource as well, and possibly other reproducibility issues may be simpler ;)

I downloaded the sources for this package from 'savannah' at https://savannah.nongnu.org/projects/gpsd, and then in those sources I looked for "Environment" and "GPSD_SOCKET". This turned up `./systemd/gpsdctl@.service.in` which has:
```
Environment="GPSD_SOCKET=@RUNDIR@/gpsd.sock"
```
So apparently `@RUNDIR@` is different. Searching for RUNDIR I found `./SConscript` with:
```
    ('@RUNDIR@',     env['rundir']),
```
... and a bit earlier in that file:
```
# darwin and BSDs do not have /run, maybe others.
if os.path.exists("/run"):
    rundir = "/run"
else:
    rundir = "/var/run"
```
So the difference seems to be in whether `/run` exists in the build sandbox. Then I tested with a small derivation:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation rec {
  pname = "foo";
  version = "bar";
  src = ./.;
  buildPhase = ''
    echo 'x'
    ls /run
    echo 'y'
  '';
}
```
Which showed:
```
$ nix-build ./test.nix
this derivation will be built:
  /nix/store/kbf8bkh100wqagdhbl8mif26incl0qzz-foo-bar.drv
building '/nix/store/kbf8bkh100wqagdhbl8mif26incl0qzz-foo-bar.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/112jaag2blwmzxkmkmvr9h3xj4i7jfcy-tt
source root is tt
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
x
binfmt
y
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
error: builder for '/nix/store/kbf8bkh100wqagdhbl8mif26incl0qzz-foo-bar.drv' failed to produce output path for output 'out' at '/nix/store/kbf8bkh100wqagdhbl8mif26incl0qzz-foo-bar.drv.chroot/root/nix/store/57xachk7pmnxv51vb1zs9x6rbvzmf1sv-foo-bar'
```
The interesting bit here is 'x binfmt y': apparently the difference between my machine and yours/hydra is that my build sandbox has /run/binfmt. That was the hint I needed to remember I have `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` configured in my `configuration.nix`: indeed that controls whether /run/binfmt exists in the build sandbox.

Now that we have a better idea where the nondeterminism comes from, the question now becomes how to fix it. Perhaps we should make the build sandbox more deterministic by always creating a `/run`, even when there's nothing like binfmt enabled? Or, more 'surgical', create a patch that edits the `SConscript` to always us `/run` even when it does not exist in the sandbox?
