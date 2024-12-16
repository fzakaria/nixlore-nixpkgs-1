From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Mon, 16 Dec 2024 13:29:28 +0000
Message-ID: <351002.rc1886819618@nixpkgs.nixlore.dev>
In-Reply-To: <351002.patch.8ccdf3e06ca4@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.patch.8ccdf3e06ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1886819618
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

This should probably be `config.zramSwap.enable` for clarity.
