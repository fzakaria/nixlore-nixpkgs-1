From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: warn if `-trimpath` or `-mod=` is used, remove explicit usage
Date: Sun, 28 Jan 2024 18:57:19 +0000
Message-ID: <278115.rc1468919877@nixpkgs.nixlore.dev>
In-Reply-To: <278115.patch.63a052eb5759@nixpkgs.nixlore.dev>
References: <278115@nixpkgs.nixlore.dev> <278115.patch.63a052eb5759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278115#discussion_r1468919877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
> @@ -89,7 +91,7 @@ let
>  
>      GO111MODULE = "off";
>      GOTOOLCHAIN = "local";
> -    GOFLAGS = lib.optionals (!allowGoReference) [ "-trimpath" ];
> +    GOFLAGS = GOFLAGS ++ lib.optionals (!allowGoReference) [ "-trimpath" ];

```suggestion
    GOFLAGS = GOFLAGS ++ lib.optional (!allowGoReference) "-trimpath";
```
