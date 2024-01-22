From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Mon, 22 Jan 2024 11:39:53 +0000
Message-ID: <282286.c1903824617@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1903824617
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, crystal2nix, which is used for collecting collision dependencies doesn't run post_install targets in shard.yaml from blake3.cr.

> In other words, whatever I write in the blake3.cr's Makefile, it won't run. It works on x86_64 because your repository contains prebuild [libblake3.a](https://github.com/GeopJr/blake3.cr/blob/main/blake3c/libblake3.a).

Nice catch thanks!

I don't like that it relies on a postinstall script either :/
I do have an idea, maybe I could check with crystal macros if blake3c is available and only compile it if it isn't without relying on postinstall. I'll need some time to test it properly (if it can be done at all), if possible please postpone this update until 3.7.1! Sorry for the inconvenience :bow:
