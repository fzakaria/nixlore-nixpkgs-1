From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Fri, 26 Jan 2024 15:39:50 +0000
Message-ID: <282286.c1912268896@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1912268896
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't setup a nix environment at the moment so I'll try to describe the build steps if it helps at all, otherwise do what you believe it's best!

When the crystal compiler builds collision, in the preprocessing phase, it will check if `lib/blake3/blake3c/libblake3.a` exists. If it doesn't it will run the `compile_blake3.cr` script that will prepare the right commands to build blake3c for the current arch and execute them.

From my understanding based on your last comment, the problem is here, `lib/blake3/` is read-only. Not sure why that is as I'm sure other shards in other crystal programs *might* also need to modify their files with macros but :shrug: 

Some other stuff might worth looking into:
- `crystal/build-package.nix` includes some additional options, not sure if it's possible to make it run `crystal run blake3/src/compile_blake3.cr` (or whatever its path is there) so it builds blake3c in advance
- If in the future you find a better way to provide libblake3.a you can skip blake3.cr building it by setting `BLAKE3_CR_DO_NOT_BUILD=1`

No idea if anything else can be done from my side and don't really want to waste more of your time with more patch releases so I'd say go ahead and package it however you see fit and when I setup nix again I'll revisit it! Thanks again!
