From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Tue, 29 Oct 2024 09:23:33 +0000
Message-ID: <351002.rc1820419376@nixpkgs.nixlore.dev>
In-Reply-To: <351002.patch.8ccdf3e06ca4@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.patch.8ccdf3e06ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1820419376
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +92,46 @@ in
> [...]
> +          - `vm.page-cluster = 0` disables page prefetching
> +
> +          This option when enabled, sets these sysctls when you also
> +          enable the zramSwap module.
> +
> +          Defaults to `true`.
> +        '';
> +      };

Not sure if it's wise to pack several "optimizations" (they are not by default for a reason) together, and setting such initial values.
