From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 07:37:09 +0000
Message-ID: <323696.rc1660602764@nixpkgs.nixlore.dev>
In-Reply-To: <323696.r2150621539@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.r2150621539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1660602764
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/default.nix b/pkgs/by-name/li/liana/default.nix
> @@ -61,27 +63,29 @@ rustPlatform.buildRustPackage rec {
> [...]
>        desktopName = "Liana";
>        comment = meta.description;
>      })
> -  ];
> +  ] else null;
>  
> -  doCheck = true;
> +  doCheck = if withGui then true else false;

Is something failing for `lianad`?
