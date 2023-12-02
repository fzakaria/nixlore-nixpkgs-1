From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Sat, 02 Dec 2023 20:46:16 +0000
Message-ID: <265504.rc1412870182@nixpkgs.nixlore.dev>
In-Reply-To: <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1412870182
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
> @@ -1,16 +1,19 @@
> [...]
> +{ name
> +, app ? null
>  , platformVersion ? "33"
>  , abiVersion ? "armeabi-v7a"
>  , systemImageType ? "default"
> -, enableGPU ? false
> -, extraAVDFiles ? []
> +, enableGPU ? false # Enable GPU acceleration. It's deprecated, instead use `configOptions` below.

It should use a warning, something similar to what we did in cmake:

https://github.com/NixOS/nixpkgs/blob/e274bc3056e1062f9b98d8f473ae8b65ffe8c6b5/pkgs/by-name/cm/cmake/package.nix#L20C21-L20C21
