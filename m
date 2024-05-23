From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Thu, 23 May 2024 12:43:38 +0000
Message-ID: <309595.c2127014861@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2127014861
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @markuskowa for putting up this PR for review.
> 
> Please find attached a few suggestions for general improvement. I've summarised a few additional points below where I wasn't able to comment on the code directly:
> 
> * ` ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]`
>   could be simplifed to ` ++ lib.optional mpiSupport "-DHDF5_ENABLE_PARALLEL=ON"`


Thanks for your feedback. However, I think your suggestions are beyond the scope of this PR and are better suited for a "refactor PR". 

> * `with lib;` should probably be removed from `meta` (see [Tracking issue: remove overuses of `with lib;` #208242](https://github.com/NixOS/nixpkgs/issues/208242))

I  think that the in the context of `meta` it is not an overuse. It is limited to the very small scope of `meta` and such is an appropriate use of `with`.

> * Updating this package provides an opportunity to move it to `pkgs/by-name/hd/hdf5/package.nix`

From my understanding existing packages should remain where they are. They will me moved to pkgs/by-name in the future by means of automatic tooling.
