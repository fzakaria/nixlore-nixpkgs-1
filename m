From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add KeePassXC program settings
Date: Fri, 14 Feb 2025 16:31:04 +0000
Message-ID: <262631.c2659777360@nixpkgs.nixlore.dev>
In-Reply-To: <262631@nixpkgs.nixlore.dev>
References: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631#issuecomment-2659777360
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't related to HM. What could be done is to set `--config`/`--localconfig` or `KPXC_CONFIG`/`KPXC_CONFIG_LOCAL` in a wrapper, and point keepassxc there (the default dirs are `~/.config/keepassxc/keepassxc.ini` and `~/.cache/keepassxc/keepassxc.ini` respectively, but those are user-specific).

I assume since this is system-level config, we want to set the first of the pair (i.e. the "roaming" config).

Building our own config here is doable but only insofar that certain features aren't in use - e.g. KeeShare generates some wacky xml-as-string structure, I don't think we'd want to build that in nix.
