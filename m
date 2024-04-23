From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 23 Apr 2024 16:48:13 +0000
Message-ID: <306172.rc1576574321@nixpkgs.nixlore.dev>
In-Reply-To: <306172.rc1576403372@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev> <306172.rc1576403372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#discussion_r1576574321
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/new-modules/package-sets.nix b/pkgs/development/cuda-modules/new-modules/package-sets.nix
> @@ -0,0 +1,253 @@
> [...]
> +              # Import the builder function.
> +              (flip builtins.import (
> +                meta
> +                // {
> +                  src = fetchzip {
> +                    hash = meta.narHash;
> +                    url = config.utils.mkRedistURL meta.redistName (config.utils.mkRelativePath meta);
> +                  };

I see what you mean — I do something similar in the scripts to get the narHash. I use `fetchurl` with the upstream hash, then use `srcOnly` to unpack it, and take the narHash of the result of the `srcOnly` package. We could do the same thing here as a proof that the narHash is valid.

One thing to note: that would also increase the size of the `index.json` file as we account for two hashes for each file.

EDIT: Although, I don’t know it’s common to use such a pattern. From what I’ve seen, the fixed output derivations don’t provide a proof or any sort of mechanism to reproduce them (though I have not looked deeply).

Ideally we’d just use the `fetchurl` -> `srcOnly` pattern and enable content addressed derivations, but fixed output is the closest we can get at the moment.
