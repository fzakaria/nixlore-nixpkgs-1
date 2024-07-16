From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unhide: init at 20220611
Date: Tue, 16 Jul 2024 11:47:50 +0000
Message-ID: <327557.c2230692104@nixpkgs.nixlore.dev>
In-Reply-To: <327557@nixpkgs.nixlore.dev>
References: <327557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327557#issuecomment-2230692104
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- install hooks are missing
- enable `strictDeps = true;`
  - sometimes dependencies aren't listed as `nativeBuildInputs`, ~~I'd guess, `procps` for example.~~
  - test `pkgsCross` build: `nix build .#pkgsCross.aarch64-multiplatform.unhide`
- `dontConfigure`, `env.NIX_CFLAGS_COMPILE` is `configurePhase` (not following [phases order](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases))
- nixpkgs does not include `v` in versions, like: `v20220611` would be `20220611` (alter commit message)
- c compiler things: I would prefer someone more into C things would review this. The compiler flags listed as that is weird. No makefile in project, but there is a `build_all.sh`. Wouldn't be better to execute it? What is different? I know @Wegank is very good with C things.
- nit: I'd order attrs by alphabetical order (it feels nicer and is objective)
