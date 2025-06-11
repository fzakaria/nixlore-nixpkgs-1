From: "daniel-sampliner" <daniel-sampliner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s6-rc-man-pages: 0.5.5.0.1 -> 0.5.4.1.2
Date: Wed, 11 Jun 2025 15:04:12 +0000
Message-ID: <415336.c2963191790@nixpkgs.nixlore.dev>
In-Reply-To: <415336@nixpkgs.nixlore.dev>
References: <415336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415336#issuecomment-2963191790
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this is a problem with nix-update and sourcehut. nix-update grabs all the releases from [sourcehut's release RSS feed](https://git.sr.ht/~flexibeast/s6-rc-man-pages/refs/rss.xml). We can see that feed isn't sorted in terms of releases, and then nix-update is using the [first entry](https://github.com/Mic92/nix-update/blob/main/nix_update/version/sourcehut.py#L25), resulting in the downgrade we see here.

I see there's an issue with `nix-update` upstream: https://github.com/Mic92/nix-update/issues/271.

IMO let's just remove the updateScript from this s6-rc-man-pages for now.
