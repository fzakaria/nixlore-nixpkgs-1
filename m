From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Fri, 28 Jun 2024 06:03:17 +0000
Message-ID: <318872.c2196202865@nixpkgs.nixlore.dev>
In-Reply-To: <318872@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#issuecomment-2196202865
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I think this needs to be reverted, but there's still something we could do to reduce the rebuilds as mentioned in the motivation: switch to using builtins.toFile everywhere we don't need references, and document clearly that builtins.toFile should be preferred where possible.

Good catch; just noticed even [the manual section about `toFile`](https://nix.dev/manual/nix/2.22/language/builtins#builtins-toFile) mentions this:

>  It is also not possible to reference the result of a derivation. If you are using Nixpkgs, the `writeTextFile` function is able to do that.

So I guess we don't want to break that escape hatch.
