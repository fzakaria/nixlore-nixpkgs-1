From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_cuobjdump: $out is empty
Date: Wed, 13 Dec 2023 15:35:51 +0000
Message-ID: <273321.c1854158328@nixpkgs.nixlore.dev>
In-Reply-To: <273321@nixpkgs.nixlore.dev>
References: <273321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273321#issuecomment-1854158328
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose it wouldn't be unfair to say that this is an instance of the "we've stringified our data and failed to parse it again" issue?

I think that’s fair to say.

As I view it, the actual build is always done by a bash script. We can either write it entirely in bash, or template it (like we do currently). Both come with tradeoffs.

In my opinion, the boost we get in expressivity from lifting some parts of the build up into Nix expressions (so we can use attribute sets and functions in the library) outweigh the cost of making sure we’re producing well-formed bash.

Although, that does fall apart sometimes (like here, where we were missing a new line).

I’ve not tried to rewrite the install phase as a static bash script which leverages structured attributes, but I do wonder if it would have been as easy to debug? At least with the approach of using Nix as a templating language for bash we can use nix eval on the install phase to see the result.

@SomeoneSerge thoughts?
