From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: introduce options to set a sort-key for systemd-boot entries
Date: Mon, 29 Jan 2024 14:41:57 +0000
Message-ID: <283547.c1914833414@nixpkgs.nixlore.dev>
In-Reply-To: <283547@nixpkgs.nixlore.dev>
References: <283547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283547#issuecomment-1914833414
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are you using the bootspec to convey the `sort-key`? This means that the `sort-key` will be set per generation, is that what you want and if yes can you explain the advantages compared to setting it for all generations?

So that we can have a separate value for `sort-key` for specialisations and have those specialisations sorted correctly even if they later get removed from the NixOS config. In the builder script, we recover the specialisations from the bootspec info, and so if we put this info in the bootspec, then we can easily override this in specialisations and every generation/specialisation will get the right sort key, even if the specialisation was removed from the nix code.

The alternative, would be to build a mapping of specialisations to their sort keys from the nix side, write that out as a JSON file in the store, pass the store path into the builder, and then have the builder read the sort keys from there.
This breaks down though for specialisations that were removed from the config, since we won't know anymore what their sort-keys were.

It's a trade-off, but I think it's potentially worse to lose information on the sort keys of specialisations that were removed from the config and have them suddenly be sorted completely differently from before. The current implementation keeps such entries sorted the way they were initially defined.
