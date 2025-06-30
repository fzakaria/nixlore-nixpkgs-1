From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotify-server{,.ui}: modernize; remove Go reference
Date: Mon, 30 Jun 2025 12:39:04 +0000
Message-ID: <421071.rc2174977364@nixpkgs.nixlore.dev>
In-Reply-To: <421071.rc2174921911@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev> <421071.rc2174921911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071#discussion_r2174977364
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
> @@ -28,20 +28,19 @@ buildGoModule (finalAttrs: {
>      sqlite
>    ];
>  
> -  ui = callPackage ./ui.nix { };
> +  ui = callPackage ./ui.nix { inherit (finalAttrs) src version; };
>  
>    preBuild = ''
> -    if [ -n "$ui" ] # to make the preBuild a no-op inside the goModules fixed-output derivation, where it would fail

To be honest, I wasn’t quite sure why this was using the `$ui` env var to pass in the frontend path. Using `${ui}` directly ensures that the evaluation order is explicit and the value is defined. That’s why I updated it to follow this approach.

I’m guessing the original idea might have been to make `ui` overrideable, but now that we’re using `finalAttrs` to resolve it, that extra indirection doesn’t seem needed anymore.

So I think the conditional check can safely be dropped, and referencing `${finalAttrs.ui}` directly should be clearer and a bit more efficient too — let me know if I’m missing something though!
