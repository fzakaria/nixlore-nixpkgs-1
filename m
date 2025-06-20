From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 20 Jun 2025 04:27:54 +0000
Message-ID: <415090.c2989758986@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2989758986
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This means, if there were ever to be a conflict of paths between
> > `rpi-imager` and `xz`, `rpi-imager` would have a higher priority.
> 
> So, I think there are two cases where you run into this:
> 
>     * if you choose a different implementation (e.g. GNU coreutils vs. uutils). Then doing `hiPrio uutils-coreutils` is IMHO the correct thing to override.

I agree. But IMHO, the packages in `requiredPackages` should have a higher priority and their output paths should not be overridden by any other packages.

> > This is just one instance of such an error that I only happened to
> > notice because of a guide I was writing.
> 
> This is probably the interesting thing to discuss about: were the collisions you encountered accidental (such as the xz thing) or was there a different reason? Right now, I'm not aware of a third case which is the reason for my skepticism.

I don't follow. I explained why I thought the collision occurred. I came to the conclusion that due to the current state, `xz` had the lower priority of 8 while `rpi-imager` had a higher priority of `5` and since the `${pkg}/bin/xz` path collided, the higher priority of `rpi-imager` was used to link `sw/bin/xz` to `${pkgs.rpi-imager}/bin/xz` instead of `${pkgs.xz}/bin/xz`.

I don't know what you mean by "accidental." But I do believe that setting a lower priority for `requiredPackages` is plain wrong. They should either have the same priority as all other packages (to figure out collisions) or have a higher priority. The first commit allows one to set a negative value (say `-15` for example) to ensure that all required packages have a high priority.

> 
> > Instead of directly assigning a derivation to `system.path`, a "dummy"
> > option now exists (`system.pathDrv`) which contains the initial
> > `system-path` derivation.
> 
> I'm wondering if adding a `environment.ignoreCollisions` (or in whatever else namespace) would be better just like we do for e.g. `environment.extraOutputsToInstall`. I don't see much of a reason to override random buildEnv-attributes and this would also mean that there are two ways now to do the exact same thing (i.e. specifying which outputs to install).

Yeah that sounds better than my approach. I reworked the second commit and force pushed it.
