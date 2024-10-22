From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: Browser doesn't work
Date: Tue, 22 Oct 2024 09:37:55 +0000
Message-ID: <350266.c2428787124@nixpkgs.nixlore.dev>
In-Reply-To: <350266@nixpkgs.nixlore.dev>
References: <350266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350266#issuecomment-2428787124
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No.

...can you try it? Does it fix the issue?

In general, if a package does not work on its own and there is an option with the same name, it's likely necessary and you should try enabling it.

> Is there a reason that ladybird needs a system configuration option?

Yes, it's because ladybird looks for fonts in standard locations under `$XDG_DATA_DIRS`, and by default NixOS does not put fonts under that location. `programs.ladybird.enable` is almost an alias for `fonts.fontDir.enable`:

https://github.com/NixOS/nixpkgs/blob/a9b86fc2290b69375c5542b622088eb6eca2a7c3/nixos/modules/programs/ladybird.nix#L12 

This will no longer be necessary if/when upstream switches to fontconfig (looks like they are [working on it](https://github.com/LadybirdBrowser/ladybird/pull/1736)).

> Couldn't the necessary fonts be included in the derivation?

No. The fonts you are going to install in your system are not known at package build time. However, we could include a fallback font. I'm reluctant to do that myself because ladybird is a fast-moving target and the package is already pretty complex, but I would probably accept a pr.
