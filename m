From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build failure by changing dependency version
Date: Mon, 30 Sep 2024 00:48:03 +0000
Message-ID: <345356.rc1780265356@nixpkgs.nixlore.dev>
In-Reply-To: <345356.rc1780257086@nixpkgs.nixlore.dev>
References: <345356@nixpkgs.nixlore.dev> <345356.rc1780257086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345356#discussion_r1780265356
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -93,7 +93,7 @@ let
>      ];
>    };
>  
> -  metalFrameworks = with darwin.apple_sdk_11_0.frameworks; [
> +  metalFrameworks = with darwin.apple_sdk.frameworks; [

Thanks. You seem to know more about darwin than I do: do you know what the "right" package set to use would be? Version 11.0 seems not to be the best choice if there are other versions (such as 11.3) in use on real systems.
