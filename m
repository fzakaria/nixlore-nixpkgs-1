From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: marked as broken on Darwin/macOS
Date: Tue, 11 Mar 2025 19:40:14 +0000
Message-ID: <388984.c2715508998@nixpkgs.nixlore.dev>
In-Reply-To: <388984@nixpkgs.nixlore.dev>
References: <388984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388984#issuecomment-2715508998
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, in #369788 ghostty got set to broken on darwin (they explain why there), and then that got partly fixed in #376427. Now, [someone said there's a bigger issue at hand](https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2617906115), and it was also [said that building from source isn't possible as of now](https://github.com/NixOS/nixpkgs/pull/371984#issuecomment-2576538911).

If you **really** want to use ghostty through nix-darwin and not through brew or just their plain DMG files before building from source becomes a thing, there's still a [binary drv](https://github.com/nix-community/nur-combined/blob/main/repos/DimitarNestorov/pkgs/ghostty.nix#L65) on the NUR, but I doubt this will get into nixpkgs.

CC @jcollie @pluiedev @getchoo as they maintain the package (and also the software itself, hurray 1st party nix support). I don't think they'd have any news on this though, as ghostty.org still doesn't mention source builds for mac, and [the derivation in the ghostty repo](https://github.com/ghostty-org/ghostty/blob/main/nix/package.nix) only specifies linux targets.
