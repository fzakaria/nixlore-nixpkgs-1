From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Thu, 15 Feb 2024 06:57:18 +0000
Message-ID: <286596.rc1490501779@nixpkgs.nixlore.dev>
In-Reply-To: <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev> <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#discussion_r1490501779
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -210,19 +270,35 @@ in {
> [...]
> +        # https://www.knot-dns.cz/docs/3.3/singlehtml/index.html#pre-requisites
> +        xdpCapabilities = lib.optionals (cfg.enableXDP) [
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_RAW"
> +          "CAP_SYS_ADMIN"
> +          "CAP_IPC_LOCK"
> +        ] ++ lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "5.11") [
> +          "CAP_SYS_RESOURCE"

This could theoretically be tricky for people who do `nixos-rebuild switch` when kernel branch changes (instead of `nixos-rebuild boot`).  But it seems OK not to safeguard against that here, as it's quite a rare combination in this case: knot+XDP + _downgrading_ across 5.11 boundary.
