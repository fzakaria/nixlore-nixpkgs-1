From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Mon, 06 May 2024 14:10:43 +0000
Message-ID: <305278.c2096116283@nixpkgs.nixlore.dev>
In-Reply-To: <305278@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#issuecomment-2096116283
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, i adjusted this pull request. It no longer needs to modify the tlp nixos module.
Instead, the tlp nixos module is now completely untouched and still applies its config in the global config location of `/etc/tlp.conf`. tlpui places its config files in `/etc/tlp.d/30-tlpui.conf` instead.
This approach has a couple interesting quirks but is an overall improvement:
- currently, it outright crashes if `/etc/tlp.d` does not yet exist as a directory.
- the changes made in tlpui do persist even after uninstalling tlpui
- nix settings for tlp takes precedence over tlpui, which means at least the end result can still be fully determined by nix even with left-over config files.
Ideally, I'd write a nixos module for tlpui instead, with tlpui writing to a special location and the nixos module symlinking the config result into place ensuring both tlp.d exists and is being properly cleaned up on uninstall.
