From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Tue, 12 Mar 2024 16:44:35 +0000
Message-ID: <294793.rc1521805652@nixpkgs.nixlore.dev>
In-Reply-To: <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev> <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#discussion_r1521805652
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    uvicorn
> +    starlette
> +    websockets
> +    docutils
> +    black
> +  ];
> +
> +  meta = with lib; {

Either remove `with lib;` and use `lib.licenses` (and `lib.platforms`) or keep `with lib;`, but drop `lib.` from before `maintainers`

Also, I setting `platforms` to `platforms.all` is unnecessary for python builders
