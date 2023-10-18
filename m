From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: 1.160.0 -> 1.184.0
Date: Wed, 18 Oct 2023 15:02:38 +0000
Message-ID: <261813.rc1364041753@nixpkgs.nixlore.dev>
In-Reply-To: <261813.rc1363927467@nixpkgs.nixlore.dev>
References: <261813@nixpkgs.nixlore.dev> <261813.rc1363927467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261813#discussion_r1364041753
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -43,7 +43,11 @@ let
> [...]
>      sourceRoot = "${fullSrc.name}/frontend";
>  
> -    npmDepsHash = "sha256-GUrOfN3SyxkvQllgHXDao8JFl5zY4DBxftelsX0Rkqo=";
> +    npmDepsHash = "sha256-pGTJfVXo7nPIzwVIVxOm1pTd+7CbnKCnaQMYC+GkSAI=";
> +
> +    # without these you get a
> +    # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
> +    NODE_OPTIONS="--max-old-space-size=8192";

done, thank you for the suggestion.
