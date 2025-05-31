From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Sat, 31 May 2025 11:40:57 +0000
Message-ID: <409385.rc2117739054@nixpkgs.nixlore.dev>
In-Reply-To: <409385.rc2117624467@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev> <409385.rc2117624467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#discussion_r2117739054
X-GitHub-Login: GrimmTheShrimp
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

the "doesn't break" part is achieved in the next line, by `lib.meta.availableOn stdenv.buildPlatform systemdMinimal`.
The reason why i also wanted to check if udev would be supported by the final system because some udev rules support scripting - which *do* break on being checked with `udevadm`. However, currently none of our valid udev rules actually have that scripting afaict.
