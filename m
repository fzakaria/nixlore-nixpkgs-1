From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Wed, 08 Jan 2025 21:17:08 +0000
Message-ID: <370704.c2578685646@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2578685646
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohhh ok thanks! That makes a lot more sense!

Basically what I wanted was to be able to manage all the settings from NixOS, with the exception of `SAVE_CONFIG`. I'd only want to modify `printer.cfg` manually to quickly test something, and then I would move it over to my NixOS config when I was ok with the change.

It's sounds like you designed `mutableConfig` to basically keep NixOS from touching the config, except for initialization. I think it was wrong for me to put the behaviour I wanted into the `mutableConfig` option then.

How would you feel about a new `managedConfig` option that replaces "immutable" configs? Then `mutableConfig` could be deprecated in favour of setting `managedConfig = false`.
