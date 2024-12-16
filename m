From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Mon, 16 Dec 2024 12:19:58 +0000
Message-ID: <365364.rc1886724418@nixpkgs.nixlore.dev>
In-Reply-To: <365364.rc1886674015@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev> <365364.rc1886674015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#discussion_r1886724418
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -522,6 +522,13 @@ let
> [...]
>          })
> +      ]
> +      ++ lib.optionals (chromiumVersionAtLeast "131" && stdenv.hostPlatform.isAarch64) [
> +        # Reverts decommit pooled pages which causes random crashes of tabs on systems
> +        # with page sizes different than 4k. It 'supports' runtime page sizes, but has
> +        # a hardcode for aarch64 systems.
> +        # https://issues.chromium.org/issues/378017037
> +        ./patches/chromium-131-aarch64-page-sizes.patch

I was trying hard to get it to work but couldn't for some reason, I think I was trying
```
extraPrefix = "v8"
```
without the trailing `/`, maybe that was the case :+1:
