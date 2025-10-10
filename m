From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 08:55:31 +0000
Message-ID: <421125.c3388956134@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3388956134
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also a general question: shouldn't PURL be copied from `src` by default in the generic mkDerivation?

there is mkDerivation.src and mkDerivation.srcs, For the sake of performance I would like to specify/pass it through only, where i know that it will have an effect and where it is required. Do you see it reasonable to have this for simple derivations like runCommand? I don't

I implemented all of your optimizations in 1f173d017207dc039a1c2494fd88c20d757d864c, however the optimizations leads to infinite recursion everywhere, since maintainers self-reference themself in drv.src, so drv.src.rev == drv.version. This means the identifiers need to get picked on purpose. The recursion problem is IMHO another reason that implementation in mkderivation does not make sense.

The ruby part and the fetchFromGithub still make sense, they are incorporated.
