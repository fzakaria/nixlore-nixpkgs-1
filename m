From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.binsh` does no sanity checking
Date: Thu, 30 Nov 2023 19:33:50 +0000
Message-ID: <270978.c1834426105@nixpkgs.nixlore.dev>
In-Reply-To: <270978@nixpkgs.nixlore.dev>
References: <270978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270978#issuecomment-1834426105
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa True, its not visible. Still, **other** options refer to it, by mentioning it as their default.

`systemd.services.<name>.confinement.binSh`

This makes the information leak obviously. And in the case Teijing mentions, an unexperienced user found a mention of that value in the (inofficial) wiki, missed or ignored the warning to not touch the option, and set it to `pkgs.fish`, which blew up their system, as from then on `/bin/sh` was a link to a *folder*. Subsequent activations failed because of that, as the "fixed" link was tried to be created at `/bin/sh/sh` due to the way how everything is implemented.

After the problem and the source of the information got identified, some kind member quickly removed that section from the Wiki, though god knows how many blog posts out there some how mention this option as the way to go? There we can not just edit the text. God knows how many AIs have or will suggest to set this value to garbage?

Documented or not, this is an option that can cause harm to the system in a way that even experienced users might fail to resolve.

A sanity check makes a lot of sense.
