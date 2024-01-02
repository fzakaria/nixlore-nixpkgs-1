From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Tue, 02 Jan 2024 10:58:21 +0000
Message-ID: <274212.c1873880002@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1873880002
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang Yes, same behavior.

So, to summarize:
1. We can download morgen 3.0.1 with the old link structure (i.e. https://download.todesktop.com/210203cqcj00tw1/morgen-3.0.1.deb), but not with the new one: https://dl.todesktop.com/210203cqcj00tw1/versions/3.0.1/linux/deb (Error 500)
2. Neither version 3.1.3 nor 3.1.4 are downloadable by either link structure:
  a. 3.1.3 old: https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.3.deb (Error 404)
  b. 3.1.3 new: https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.3/linux/deb (Error 500)
  c. 3.1.4 old: https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.4.deb (Error 404)
  d. 3.1.4 new: https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.4/linux/deb (Error 500)

The only way to get the newest version (currently 3.1.4), is by using the rolling release link: https://dl.todesktop.com/210203cqcj00tw1/linux/deb/x64

Staying at 3.0.1 is not an option though, as it would require to stick to electron version 25 which has reached EOL and will thus receive no more security patches.

I would thus propose to use the rolling release version to update the package. This will produce hash mismatches should someone try to build from source (instead of using the nix cache) while the package in nixpkgs hasn't been updated. I think this is a fair trade-off, however, as the package, otherwise, is not usable without introducing a security hole. We should then continue to monitor the situation and update the package with the new link structure, as soon as the 500 error is resolved on their side.
