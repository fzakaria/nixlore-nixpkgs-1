From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Mon, 09 Dec 2024 19:57:33 +0000
Message-ID: <351002.rc1876665186@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1876525694@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1876525694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1876665186
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -125,6 +176,13 @@ in
> [...]
>          devices);
>  
> -  };
> +    boot.kernel.sysctl = lib.mkIf cfg.recommendedTuningSettings {
> +        "vm.swappiness" = 150;
> +        "vm.watermark_boost_factor" = 0;
> +        "vm.watermark_scale_factor" = 125;
> +        "vm.page-cluster" = 0;

Oh I didn't know about this PR, sorry!

Hmm, you added that page-cluster conditional because of that [Reddit benchmark of algorithms you linked in there](https://web.archive.org/web/20231027213550/https://old.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/). The author seems to note a minor decompression throughput gain with lz4 however with nearly double latency, but I would say that latency is more important here for interactivity.

Also the author brings home my point that the kernel defaults are assuming a non-volatile storage backed swap device / file.
