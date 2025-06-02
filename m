From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 02 Jun 2025 22:53:21 +0000
Message-ID: <392938.c2932785735@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#issuecomment-2932785735
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now use overlays locally to add both a [`drv.srcOnly`](https://git.pvv.ntnu.no/pederbs/just-nixpkgs/src/commit/6c93cb6b1157f87d9cf7f7f26c802c72049d408d/overlays.nix#L86-L92) in addition to the [`drv.src.unpacked`](https://git.pvv.ntnu.no/pederbs/just-nixpkgs/src/branch/main/overlays.nix#L106-L151) proposed in this PR, the former might be of interest to you. `drv.srcOnly` however is a `passthru` that `mkDerivation` automatically adds for the whole tree, while `drv.src.unpacked` only affects the fetchers.

If we do want to instead extend `mkDerivation` with fancy `passthru`s then it would open the door for my ideas to automatically add tests to `passthru.tests` to test fields in `meta` like `mainProgram` and `pkgConfigModules` if they are set.

However due to now having my local overlay and my approaching PhD deadline, my motivation to push through these is waning
