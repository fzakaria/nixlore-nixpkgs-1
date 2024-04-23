From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 23 Apr 2024 14:51:39 +0000
Message-ID: <306172.rc1576403372@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#discussion_r1576403372
X-GitHub-Login: SomeoneSerge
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

One itch I have about this is that we don't include a proof that these narHash-es are actually derived from the tarballs and hashes declared in upstream manifests.

On the other hand with two layers of FODs, `let a = fetchurl { hash = upstreamHash; ... }; in runCommand "unzipped" { hash = narHash; ... } "tar -xf ${a} ..."`, we could just cache the output of the latter, but we could also rebuild it as long as nvidia keeps providing the tarball, thereby offering a "proof" that the hash is legit... of course this is all rather superficial
