From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sops + age plugin wrapper
Date: Tue, 01 Apr 2025 14:33:38 +0000
Message-ID: <395189.rc2022991122@nixpkgs.nixlore.dev>
In-Reply-To: <395189.patch.5e4381c1c4e7@nixpkgs.nixlore.dev>
References: <395189@nixpkgs.nixlore.dev> <395189.patch.5e4381c1c4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395189#discussion_r2022991122
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
> @@ -46,12 +56,38 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  postInstall =
> +    let
> +      binPath = lib.makeBinPath plugins;
> +    in
> +    ''
> +      wrapProgram "$out/bin/age" \

Similar proposal here.
