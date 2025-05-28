From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.mapping: 1.4.2 -> 1.4.3
Date: Wed, 28 May 2025 01:39:07 +0000
Message-ID: <406300.c2914623677@nixpkgs.nixlore.dev>
In-Reply-To: <406300@nixpkgs.nixlore.dev>
References: <406300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406300#issuecomment-2914623677
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds, yes this output is expected. Octave is a weird packaging environment. Every octave package's output (rather any Octave package produced by `buildOctavePackage`) is a tarball. Building a single `octavePackage.*` is useless (unless you want the compiled output). 

Instead, you must couple your package selection with an `octave` package using the `withPackages` function. If you do that, then each package's output tarball is then fed into an octave environment where the tarball is unpacked and the requested Octave has the packages installed.

```sh
nix-shell -p 'octave.withPackages (os: with os; [ mapping ])'
```
will install `octavePackages.mapping` into the correct spot in the environment, make octave aware of it, and make the `octave` command available for use.

See the nixpkgs documentation for more explanation.
https://nixos.org/manual/nixpkgs/stable/#ssec-octave-packaging
