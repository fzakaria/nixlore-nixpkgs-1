From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Sat, 31 May 2025 11:34:49 +0000
Message-ID: <409385.rc2117736515@nixpkgs.nixlore.dev>
In-Reply-To: <409385.rc2117624467@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev> <409385.rc2117624467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#discussion_r2117736515
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udevCheckHook/package.nix b/pkgs/by-name/ud/udevCheckHook/package.nix
> @@ -2,12 +2,20 @@
> [...]
> +  stdenv,
>  }:
> -
> +let
> +  # udev rules can only be checked if systemd (specifically, 'udevadm') can be executed on build platform
> +  # if udev is not available on hostPlatform, there is no point in checking rules
> +  applyHook =
> +    lib.meta.availableOn stdenv.hostPlatform udev

I think I disagree with the reasoning here. The important thing is that this hook doesn’t break when it can’t use `udev`, like on Darwin. It’s fine if we check `udev` rules included in a non‐Linux package, as long as the platform we’re building on actually supports it. So `buildPlatform` and `hostPlatform` are both fine.

If `udev` built everywhere, there’d be no reason not to check things unconditionally for simplicity.
