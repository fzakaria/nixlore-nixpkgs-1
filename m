From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: add IOKit to enable custom baudrates on darwin
Date: Sat, 09 Mar 2024 13:08:56 +0000
Message-ID: <289508.rc1518570895@nixpkgs.nixlore.dev>
In-Reply-To: <289508.patch.dbe6d75c3a3e@nixpkgs.nixlore.dev>
References: <289508@nixpkgs.nixlore.dev> <289508.patch.dbe6d75c3a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289508#discussion_r1518570895
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tio/default.nix b/pkgs/tools/misc/tio/default.nix
> @@ -13,7 +13,8 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>  
> -  buildInputs = [ inih ];
> +  buildInputs = [ inih ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.IOKit ];

```suggestion
    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.IOKit ];
```

Calling `darwin.IOKit` is not common.

https://github.com/NixOS/nixpkgs/blob/6074e65d28612f97f54f4119595683e6f0065fb6/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L108-L110
