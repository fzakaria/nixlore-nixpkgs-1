From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.15.2 -> 2.16.0
Date: Mon, 03 Mar 2025 01:24:10 +0000
Message-ID: <386424.rc1976777255@nixpkgs.nixlore.dev>
In-Reply-To: <386424.patch.0a1cb045b175@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev> <386424.patch.0a1cb045b175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424#discussion_r1976777255
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -40,6 +41,7 @@ buildFHSEnv {
>        xorg.xrandr
>        zstd
>      ]
> +    ++ lib.optional useNixpkgsUmu pkgs.umu-launcher

I don't think it makes sense for this to be driven by a derivation flag.  If someone wants to use the upstream flake, they should apply it as an overlay to their NixOS or home-manager config, and then this reference to `umu-launcher` will point to the upstream version.
