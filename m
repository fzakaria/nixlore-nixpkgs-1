From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `octave.withPackages(ps: [ps.netcdf])` fails to build
Date: Fri, 19 Jul 2024 16:51:09 +0000
Message-ID: <328389.c2239629005@nixpkgs.nixlore.dev>
In-Reply-To: <328389@nixpkgs.nixlore.dev>
References: <328389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328389#issuecomment-2239629005
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to add another phase for this issue. The package is failing to compile in the buildPhase step, so this error is being caught when we want it to be. Like @7c6f434c said in #328318 (https://github.com/NixOS/nixpkgs/pull/328318#issuecomment-2238747406), we should teach `buildOctavePackage` to have `LD_LIBRARY_PATH` setup by default when building things.

I tried the following in `netcdf/default.nix` and this may do what we need (if we change it appropriately for the buidlOctavePackage script).
```nix
  LD_LIBRARY_PATH = lib.makeLibraryPath [
    netcdf
  ];
```
