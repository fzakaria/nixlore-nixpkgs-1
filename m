From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_6_10: init at 6.10
Date: Mon, 15 Jul 2024 09:14:37 +0000
Message-ID: <327275.rc1677529791@nixpkgs.nixlore.dev>
In-Reply-To: <327275.rc1677524959@nixpkgs.nixlore.dev>
References: <327275@nixpkgs.nixlore.dev> <327275.rc1677524959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327275#discussion_r1677529791
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -60,6 +61,15 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;
>  
> +  patches = lib.optionals (lib.versionAtLeast kernel.version "6.10") [
> +    # Revert patch that breaks build horribly.

Gentoo people submitted a patch upstream to actually hold pkg-config correctly: https://lore.kernel.org/linux-perf-users/20240606153625.2255470-2-amadio@gentoo.org/
