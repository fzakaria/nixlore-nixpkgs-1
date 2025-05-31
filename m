From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Sat, 31 May 2025 10:17:23 +0000
Message-ID: <409385.rc2117680492@nixpkgs.nixlore.dev>
In-Reply-To: <409385.rc2117624467@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev> <409385.rc2117624467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#discussion_r2117680492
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

huh. Interesting. Then i suppose it does need target? I (or you, if you want) can fix that. But all this causes is udev check hook to be executed on linux -> non-linux cross, and even then it will only actually fail if there are invalid udev rules.
