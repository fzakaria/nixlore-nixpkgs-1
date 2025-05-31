From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Sat, 31 May 2025 09:27:48 +0000
Message-ID: <409385.rc2117624467@nixpkgs.nixlore.dev>
In-Reply-To: <409385.patch.1461a8401c9a@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev> <409385.patch.1461a8401c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#discussion_r2117624467
X-GitHub-Login: FliegendeWurst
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

If I add udevCheckHook to `nativeInstallCheckInputs`, wouldn't this `hostPlatform` be the build platform? So this would really need to check the `targetPlatform`? (But I'm not certain how the splicing logic works in this case...)
