From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 18:34:33 +0000
Message-ID: <404226.c2851969096@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2851969096
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nixpkgs-reviews gives:
> > ```
> > ┃ error: builder for '/nix/store/wcjf15v86xf2cv5f7afdxq2avyar3kfs-lux-lua-0.1.0.drv' failed with exit code 101;
> > ┃        last 17 log lines:
> > ┃        > Running phase: unpackPhase
> > ┃        > unpacking source archive /nix/store/1avhjm2129cm9spvw3d66pvbcdjadcid-source
> > ┃        > source root is source
> > ┃        > Executing cargoSetupPostUnpackHook
> > ┃        > Finished cargoSetupPostUnpackHook
> > ┃        > Running phase: patchPhase
> > ┃        > Executing cargoSetupPostPatchHook
> > ┃        > Validating consistency between /build/source/Cargo.lock and /build/lux-lua-0.1.0-vendor/Cargo.lock
> > ┃        > Finished cargoSetupPostPatchHook
> > ┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
> > ┃        > Running phase: configurePhase
> > ┃        > Running phase: buildPhase
> > ┃        > Executing cargoBuildHook
> > ┃        > /build/source/lux-lua /build/source
> > ┃        > cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --f…
> > ┃        > error: the package 'lux-lua' does not contain this feature: lua21
> > ┃        > help: there are similarly named features: lua51, lua52, lua53, lua54, luajit
> > ┃        For full logs, run 'nix log /nix/store/wcjf15v86xf2cv5f7afdxq2avyar3kfs-lux-lua-0.1.0.drv'.
> > ```
> 
> Ah, we have to treat luajit differently when determining the lua feature and the output directory.

I think this is where I found a different property that contained the correlating `luaVersion` in luajit in another PR... I'll try to find what property it was.
