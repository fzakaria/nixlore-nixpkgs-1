From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Tue, 17 Dec 2024 06:45:57 +0000
Message-ID: <351002.rc1887981327@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1886819618@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1886819618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1887981327
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +103,29 @@ in
>            as there's no gain from keeping them in RAM.
>          '';
>        };
> +
> +      recommendedTuningSettings = lib.mkOption {
> +        default = true;

Yes, but the documentation will currently say it is always enabled, because it does not have that context. We're not very consistent about this in nixpkgs, but it would be nice to improve.
