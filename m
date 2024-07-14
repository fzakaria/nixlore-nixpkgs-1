From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak5_client
Date: Sun, 14 Jul 2024 19:14:42 +0000
Message-ID: <327103.c2227456320@nixpkgs.nixlore.dev>
In-Reply-To: <327103@nixpkgs.nixlore.dev>
References: <327103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327103#issuecomment-2227456320
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if that wasn't quite right. But this is my first issue for NixOS and the template suggested that if in doubt, one should also tag the person who last touched something.

In the history I also saw a last change [treewide: get rid of ~all mesa.{drivers,osmesa,libdrm} references](https://github.com/NixOS/nixpkgs/commit/f9723bc4deb6d2201334fa5c617a70507f5e5ff2#diff-e3c6b08badda3e82bbca036ecc76fa218c2847fa40a57464eaf7c35ec5c55802) from last month, which had something to do with mesa drivers.
And a quick search for `libgbm`, the library from the error message, also suggested a connection to Mesa:
"_This package contains the GBM buffer management library. It provides a mechanism for allocating buffers for graphics rendering tied to Mesa._"

I would have immediately assumed that there had been a change to the Teamspeak download and that a library had simply not been declared for the new build. But calculating the current `sha256sum teamspeak-client.tar.gz`, it is interesting to note that it still matches the one stored in the package:
`6f3bf97b120d3c799cefc90c448e45836708a826d7caa07ad32b5c868eb9181b`
