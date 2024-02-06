From: "noah-thor" <noah-thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Tue, 06 Feb 2024 07:28:49 +0000
Message-ID: <286672.rc1479324588@nixpkgs.nixlore.dev>
In-Reply-To: <286672.patch.af8b50822376@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev> <286672.patch.af8b50822376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#discussion_r1479324588
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -241,6 +241,20 @@ in {
> [...]
> +      type = types.bool;
> +
> +      description = lib.mdDoc ''
> +        Remembers the last chosen systemd-boot entry. For example, given entries A and B. If B is
> +	is selected, next boot B will automatically be highlighted instead of the latest generation.
> +	This is done by setting `default @saved` within the systemd-boot config.
> +
> +	This option will not work properly unless `boot.loader.canTouchEfiVariables = true`

As noted this requires other flags to operate properly. It seems possible to enforce this in the assertions below, but I am unfamiliar with the syntax. Are there simpler examples and/or additional resources to look at?
