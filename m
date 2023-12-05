From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 19:19:40 +0000
Message-ID: <270294.c1841472480@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841472480
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> being able to modify `nixpkgs.{overlays,config}`

Correct. These users should actively avoid `pkgs` as part of an entrypoint into NixOS, to avoid confusion and generally for the [Interface Segregation Principle](https://en.wikipedia.org/wiki/Interface_segregation_principle).

> > `pkg.configuration.config` ✔️
> 
> This is rather odd from an outsider perspective.

It's the solution with least entropy in my perspective, but I'm open to other variations. Maybe what you're suggesting, or adding `pkg.config` as a shortcut.

> Not a big fan of `lazyDerivation`, but it's probably the least bad option for now.

It's not a function to use widely, I agree, but this would be a prime use case for it.
