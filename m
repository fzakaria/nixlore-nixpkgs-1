From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 00:10:56 +0000
Message-ID: <325540.c2224149492@nixpkgs.nixlore.dev>
In-Reply-To: <325540@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#issuecomment-2224149492
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to revert `march` back to being an optional option since we can't set it automatically

~~After doing some testing, it seems like `env.NIX_CFLAGS_COMPILE` wasn't being respected *(as when building koboldcpp on x86_64-linux, it was using native regardless of any custom `march` or `mtune`)*~~

~~So to deal with that we'll need to use `postPatch` to manually patch the `Makefile`~~

~~Edit: This was a misunderstanding on my part, which I addressed here: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676100346~~

~~Although a `postPatch` is still kept to remove the hardcoded `march` and `mtune` set by the project's `Makefile`, so Nix can set its own ones.~~

Edit 2: After further investigation (https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676816433), it appears that the `cc-wrapper` script already automatically removes it, so `postPatch` just removes an unused.
