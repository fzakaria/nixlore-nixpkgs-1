From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `octave.withPackages(ps: [ps.netcdf])` fails to build
Date: Sun, 21 Jul 2024 07:54:15 +0000
Message-ID: <328389.c2241515988@nixpkgs.nixlore.dev>
In-Reply-To: <328389@nixpkgs.nixlore.dev>
References: <328389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328389#issuecomment-2241515988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package is failing to compile in the buildPhase step, so this error is being caught when we want it to be.

It doesn't seem so to me - CI was green for most platforms in https://github.com/NixOS/nixpkgs/pull/328318 before the last force-push, and also locally the build of `octavePackages.netcdf` passed...

> we should teach `buildOctavePackage` to have `LD_LIBRARY_PATH` setup by default when building things.

Hmm for comparison, `octavePackages.ltfat` doesn't fail to build, nor individually and as part of an `octave.withPackages` expression, and it uses many external libraries. However it does present an issue actually loading the package:

![image](https://github.com/user-attachments/assets/263a9e42-ce84-416e-9c5b-c8cc829fe9ea)

Hence I tend not to make this `LD_LIBRARY_PATH` hack a global solution...
