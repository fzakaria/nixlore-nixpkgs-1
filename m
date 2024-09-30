From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build failure by changing dependency version
Date: Mon, 30 Sep 2024 00:34:20 +0000
Message-ID: <345356.rc1780257086@nixpkgs.nixlore.dev>
In-Reply-To: <345356.patch.378d9759cb47@nixpkgs.nixlore.dev>
References: <345356@nixpkgs.nixlore.dev> <345356.patch.378d9759cb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345356#discussion_r1780257086
X-GitHub-Login: winterqt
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

This is a noop on aarch64-darwin, and also makes the package fail to eval on x86_64-darwin. See https://github.com/NixOS/nixpkgs/issues/345333#issuecomment-2381780634, which I suspect might fix it.
