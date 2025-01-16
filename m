From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 17:34:37 +0000
Message-ID: <373234.rc1918946451@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1918723903@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1918723903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918946451
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -129,7 +131,7 @@ let
>    wrapperArgs = builtins.concatStringsSep " " wrapperOptions;
>  
>    goBuild =
> -    if enableCuda then buildGoModule.override { stdenv = overrideCC stdenv gcc12; } else buildGoModule;
> +    if enableGPU then buildGoModule.override { stdenv = overrideCC stdenv gcc12; } else buildGoModule;

Hi,

I think is better to make a dedicated PR if you want to remove or disable this.

Best Regards
