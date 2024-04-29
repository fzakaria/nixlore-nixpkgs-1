From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Mon, 29 Apr 2024 18:41:21 +0000
Message-ID: <306172.rc1583567783@nixpkgs.nixlore.dev>
In-Reply-To: <306172.rc1576403372@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev> <306172.rc1576403372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#discussion_r1583567783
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

I'm using that pattern now:

https://github.com/NixOS/nixpkgs/blob/2fc79cf094ca3800a05fe8356278b04fc5d52756/pkgs/development/cuda-modules/new-modules/package-sets.nix#L178-L201

Seems to be working okay?
