From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 17:22:17 +0000
Message-ID: <333948.rc1725456410@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1724143683@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1724143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1725456410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -701,11 +705,14 @@ stdenv.mkDerivation (finalAttrs: {
>        # Development headers in $dev/include.
>        mit
>      ];
> -    maintainers = with lib.maintainers; [ sigmasquadron ];
> +    # This automatically removes maintainers from EOL versions of Xen, so we aren't bothered about versions we don't explictly support.

I guess it depends on what package set people are most likely to get their Xen from. `throw`s in package sets can be awkward because of Hydra eval stuff. I think that it is fine that it turns from a big “this is EOL” insecurity warning to just an error without any special `throw` message, though. We often don’t add `throw`s for packages in package sets.
