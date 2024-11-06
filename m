From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bruno-cli
Date: Wed, 06 Nov 2024 16:09:19 +0000
Message-ID: <335270.c2460191913@nixpkgs.nixlore.dev>
In-Reply-To: <335270@nixpkgs.nixlore.dev>
References: <335270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335270#issuecomment-2460191913
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to do this in a few hours/days, thanks for bumping this!
> 
> Even if they are built from the same source, I think we should create a different derivation for it. I'm looking at the output of `bruno` and I all the files look related to the GUI application, so sharing those files with `bruno-cli` wouldn't help with disk space. Maybe with build time it would be more efficient, but I (and presumably most end users and some maintainers) am not familiar with making a package produce multiple outputs where the user can choose which outputs he wants. And merging `bruno` and `bruno-cli` into one package would cause other `bruno` users to download extra files which they'll probably never use.

So creating multiple outputs from the same derivation isn't too tough. You just set `outputs = [ "out" "cli" ];` in the derivation arguments. `out` is the default derivation and is referenced in the installPhase as `$out` already. Anything that belongs in the CLI package would be installed to `$cli` in the installPhase. When people reference the `bruno` package they'll get whatever is in `$out` but they can reference `bruno.cli` if they want the CLI package.

But from what I understand, those types of packages are intended to depend on the `out` package - it's usually reserved for things like `foo.dev` and `foo.doc`. And that's definitely not what we would want here. There probably is the chance to share some of the deps or source packages, for sure. But you might be right that this deserves its own separate package.
