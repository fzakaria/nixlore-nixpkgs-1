From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: add IOKit to enable custom baudrates on darwin
Date: Sat, 02 Mar 2024 14:01:01 +0000
Message-ID: <289508.rc1509970691@nixpkgs.nixlore.dev>
In-Reply-To: <289508.patch.dbe6d75c3a3e@nixpkgs.nixlore.dev>
References: <289508@nixpkgs.nixlore.dev> <289508.patch.dbe6d75c3a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289508#discussion_r1509970691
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
> +    ++ lib.optional (stdenv.hostPlatform.isDarwin) [ darwin.IOKit ];

```suggestion
    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.IOKit ];
```
