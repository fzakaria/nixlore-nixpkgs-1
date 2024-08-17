From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 15:22:17 +0000
Message-ID: <335384.c2294889521@nixpkgs.nixlore.dev>
In-Reply-To: <335384@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#issuecomment-2294889521
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv @DontEatOreo reverting this back to draft - just realised it has a weird behaviour on Darwin,  the configuration file is not set correctly.

It should default to `$PWD/86Box.cfg`, but it only works like that on Linux.
On Darwin, it defaults to `$out/bin/86Box.cfg` for some reason (wrapper, perhaps?)

Also, overriding the configuration with `-C` doesn't seem to have effect at all on Darwin 🤔
