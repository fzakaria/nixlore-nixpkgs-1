From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Wed, 05 Mar 2025 09:19:52 +0000
Message-ID: <380294.c2700328048@nixpkgs.nixlore.dev>
In-Reply-To: <380294@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#issuecomment-2700328048
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > the aarch64-build fails, it also seems to be the case on hydra: [hydra.nixos.org/build/290725707](https://hydra.nixos.org/build/290725707). Could you look into it?
> >
> >
> > I'm not familiar with how aarch64 is built, I'm able to cross-compile with `nix build --expr 'with import <nixpkgs> { crossSystem = { config = "aarch64-unknown-linux-gnu"; }; }; callPackage ./package.nix {}'` without error. How can I reproduce the issue ?
>
> i was able to reproduce the issue by using binfmt emulation on nixos can be done via `boot.binfmt.emulatedSystems = ["aarch64-linux"]` and then build via `nix-build --argstr system aarch64-linux`
>
> searching nixpkgs for similar issue found this workaround
>
> ```
>   # error: linker `aarch64-linux-gnu-gcc` not found
>   postPatch = ''
>     rm .cargo/config.toml
>   '';
> ```
Even that builds without error for me somehow.
I'll add the fix
