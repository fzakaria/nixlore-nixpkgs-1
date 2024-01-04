From: "plietar" <plietar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix building cross-compilers for no_std targets.
Date: Thu, 04 Jan 2024 14:13:42 +0000
Message-ID: <278671.c1877159400@nixpkgs.nixlore.dev>
In-Reply-To: <278671@nixpkgs.nixlore.dev>
References: <278671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278671#issuecomment-1877159400
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "standard library" is split into a few crates, the two major ones being `core` and `std`. `core` is available pretty much on any platform, and is the only one that gets built for bare-metal targets (commonly called `no_std`). `std` contains everything that needs OS support.

(To be more precise, on `no_std` platforms you get `alloc`, `core` and `compiler_builtins`, on full-blown platforms you get a dozen or two of them)
