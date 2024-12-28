From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daemontools: fix build with gcc14
Date: Sat, 28 Dec 2024 22:35:42 +0000
Message-ID: <368939.c2564522009@nixpkgs.nixlore.dev>
In-Reply-To: <368939@nixpkgs.nixlore.dev>
References: <368939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368939#issuecomment-2564522009
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good except `fetchDebianPatch` is a bit of a footgun (the patches inevitably get removed over time); can you instead use `fetchurl` with `https://salsa.debian.org/debian/daemontools/-/raw/1844f0e704ab66844da14354a16ea068eba0403f/debian/patches/0005-fix-ftbfs.patch`?
