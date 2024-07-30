From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 30 Jul 2024 01:57:30 +0000
Message-ID: <318226.c2257313691@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2257313691
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Damn I think I've completely misunderstood cmake's docs on CMAKE_FIND_ROOT_PATH, because I thought at first it was precisely like CMAKE_PREFIX_PATH, just more controllable thanks to the `DCMAKE_FIND_ROOT_PATH_MODE_*` bool options 😱

it took me a few tries to get it to work. https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254491401 is the closest i got to what we want, except it breaks down if `NIX_STORE` ends up being `/` in which case we're back to where we started -- find_program pulling things from `CMAKE_PREFIX_PATH` rather than path.

anyway -- the patches to cmake and meson in this PR are small and hopefully easy to understand. Perhaps it is not obvious without grepping for `CMAKE_PREFIX_PATH` in the cmake code, but this PR only adds a new env var and not a cmake variable, so one can't pass in `NIXPKGS_CMAKE_PREFIX_PATH` on the cmd line or in a cmake file, needs to be the env. it is easy enough to add -- basically the same changes calling a slightly different function -- but i decided to leave it out since we weren't using it.

> > * it is only equivalent to looping over "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}" when cmake is part of nativeBuildInputs
> 
> Yes precisely my point and I've no idea if that's intentional. The only use-cases I know use cmake setup hook exclusively in nativeBuildInputs so if I were writing this I'd go for the less generic logic

i agree -- the thing i like about the current hooks is that it is possible to drop into the derivation via nix-shell and `echo $NIXPKGS_CMAKE_PREFIX_PATH` without needed to run any build phases which is also required for interacting with meson. tho perhaps it is easy enough to run the loop at load time. looking at a few of the packages that put `cmake` in `buildInputs` it works because they aren't using `strictDeps` and they also are using meson, so keeping cmake out of `nativeBuildInputs` eliminates the risk of cmake taking over the configurePhase
