From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.1-unstable-2024-01-30 -> 1.14.4
Date: Thu, 11 Apr 2024 18:04:27 +0000
Message-ID: <299660.rc1561420467@nixpkgs.nixlore.dev>
In-Reply-To: <299660.patch.596cd1416e86@nixpkgs.nixlore.dev>
References: <299660@nixpkgs.nixlore.dev> <299660.patch.596cd1416e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299660#discussion_r1561420467
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -13,13 +13,13 @@ let
> [...]
> +  version = "1.14.3";
>  
>    src = fetchFromGitHub {
>      owner = "DisplayLink";
> -    repo = "evdi";
> -    rev = "d21a6ea3c69ba180457966a04b6545d321cf46ca";
> -    hash = "sha256-Txa9yX9h3GfmHRRNvhrfrsUoQhqRWbBt4gJYAZTNe0w=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "evdi";
```

using finalAttrs here will cause overrides that change `pname` to fail to build.
