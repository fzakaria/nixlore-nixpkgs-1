From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: enable cross-compilation
Date: Wed, 06 Mar 2024 13:02:43 +0000
Message-ID: <292608.c1980826042@nixpkgs.nixlore.dev>
In-Reply-To: <292608@nixpkgs.nixlore.dev>
References: <292608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292608#issuecomment-1980826042
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have `boot.binfmt.emulatedSystems` configured? That can affect the build and is regarded as impure/unreproducible

That was it! 

I was guessing it was something related to it since both you and ofborg only failed on `hare`, which means that the cross compilation of `qbe` and `harec` had succeeded --- I've also tested building them individually after disabling `binfmt`.

Regarding the error itself, it occurs because `haredoc`, Hare's documentation tool, is being built with the cross-compiled `hare` binary instead of the one from the buildPlatform. Going to take a look at [Void Linux's package](https://github.com/void-linux/void-packages/pull/48784/files), since [they mentioned](https://lists.sr.ht/~sircmpwn/hare-users/%3Cd62782ec-021e-4ee6-849b-ca11848f3a72%40fentker.eu%3E#%3Cd62782ec-021e-4ee6-849b-ca11848f3a72@fentker.eu%3E) that they had to patch the Makefile in regards to `haredoc` to make cross-compilation work.
