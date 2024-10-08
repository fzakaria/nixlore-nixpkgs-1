From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic when boot.initrd.compressorArgs = [ "-9" ]; for "lz4" compressor
Date: Tue, 08 Oct 2024 20:12:43 +0000
Message-ID: <263215.c2400736021@nixpkgs.nixlore.dev>
In-Reply-To: <263215@nixpkgs.nixlore.dev>
References: <263215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263215#issuecomment-2400736021
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm planning a PR to add a warning note to the configuration documentation regarding how certain flags are necessary defaults for correct behaviour, but I wanted to get some advice:

1. Does it make sense for nixpkgs to enforce flag correctness? Not in totality, but for trivial compressors like lz4 where it is known ahead-of-time that `-l` is a necessary flag. Should it make sense to add an assertion or a warning, or should that be left for the user to determine?
2. Should we have an internal "essentialArgs" that contains the bare minimum defaults on top of the already existing `defaultArgs` and `boot.initrd.compressorArgs`? I think that can get a little confusing, but it was another idea I had.

Either way wanted to take more opinions about this before making a PR. I'd rather do it right once so this becomes a non-issue going forward.
