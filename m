From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: cleanup and refactor to use cmake
Date: Sat, 23 Mar 2024 12:45:53 +0000
Message-ID: <298240.rc1536627883@nixpkgs.nixlore.dev>
In-Reply-To: <298240.patch.72e5e208d03e@nixpkgs.nixlore.dev>
References: <298240@nixpkgs.nixlore.dev> <298240.patch.72e5e208d03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298240#discussion_r1536627883
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
> @@ -30,33 +30,42 @@ stdenv.mkDerivation rec {
> [...]
> +      secp256k1
> +    ]
> +    ++ lib.optionals withGui [
> +      qrencode
> +      qtbase
> +      qttools
> +    ]
> +    ++ lib.optionals withGui [ miniupnpc ];

Needs to be `withUpnp`
Will fix
