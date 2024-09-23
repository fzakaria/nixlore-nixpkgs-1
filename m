From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 24.3.1
Date: Mon, 23 Sep 2024 15:54:14 +0000
Message-ID: <342794.c2368709270@nixpkgs.nixlore.dev>
In-Reply-To: <342794@nixpkgs.nixlore.dev>
References: <342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342794#issuecomment-2368709270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixpkgs-vet another weird-ish failure mode: libgbm uses common.nix from Mesa, so it can't really go into by-name. I'm not sure if that's viable to detect statically though.

Yeah, these cases just need to grin and bear it right now. `nixpkgs-vet` doesn't know how to simulate what _would_ happen if you did the migration. If it did that, it would see another error resulting from use of common.nix from another package directory.

One way to move `libgbm` and comply with these checks would be to depend on `mesa` and use the `src`, `meta`, etc properties from that derivation.
