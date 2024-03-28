From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: warn if `-trimpath` or `-mod=` is used, remove explicit usage
Date: Thu, 28 Mar 2024 04:20:53 +0000
Message-ID: <278115.rc1542290451@nixpkgs.nixlore.dev>
In-Reply-To: <278115.rc1468919787@nixpkgs.nixlore.dev>
References: <278115@nixpkgs.nixlore.dev> <278115.rc1468919787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278115#discussion_r1542290451
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -153,7 +155,7 @@ let
>  
>      inherit (go) GOOS GOARCH;
>  
> -    GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
> +    GOFLAGS = GOFLAGS ++ lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];

Don't agree that it is nicer. I'd prefer that this be reverted.
