From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Mon, 12 Feb 2024 02:37:36 +0000
Message-ID: <288072.c1937997224@nixpkgs.nixlore.dev>
In-Reply-To: <288072@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#issuecomment-1937997224
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it better to just put the package as unfree? Because AFAIK it's kinda useless without the roms.

Not necessarily, there are open source BIOS implementations that I can imagine would work (for some of the machines), but I feel there are more things at play than just that.

For one thing, I'm a little skeptical that the 86box `roms` repository is actually legally redistributing all of the copyrighted ROM files that they have. If they are redistributing ROM images that are not distributed under terms that allow for redistribution, and don't have explicit permission to be redistributing them, then as far as I know, legally speaking, they are illicit copies. This makes it a little questionable if there should really be a derivation that pulls them in. (Disclaimer: Pretty clearly, I am not a lawyer.)

For another, even if there were not open source ROM images available for any of the machines that would actually boot in 86box, I definitely wonder if it's still not more appropriate to offer 86box with ROMs as a separate derivation. A lot of people use nixpkgs in a lot of different ways, like for example, one can use `nix develop nixpkgs#_86Box` to get a development environment for building 86box. If you make the _main_ 86Box derivation unfree by forcing unfree blobs into it, that will cause it to throw an error by default and require a workaround.

There's a lot of ways this could be gone about. We could throw in a small shell script that just clones the correct version of the `roms` repo into the user's home directory as-needed. Obviously, this just moves the concern over, but AFAIK it does at least mean that the package doesn't need to be unfree. Seems not much less reasonable than e.g. what Winetricks does when it downloads packages.

But honestly, I have no idea what the right thing to do here is. I am not suggesting any amount of authority w.r.t. how NixOS and Nixpkgs handle situations like these. Frankly, I'd really like for someone with more authority to step in and give some clarity as to the precedents so far and what would be considered acceptable here.
