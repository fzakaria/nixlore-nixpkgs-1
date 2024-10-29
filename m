From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Tue, 29 Oct 2024 11:50:10 +0000
Message-ID: <351002.rc1820648107@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1820419376@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1820419376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1820648107
X-GitHub-Login: tamara-schmitz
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

Hmm yeah. The reason why they are not the defaults is because the default is assuming that someone uses a swap partition or swapfile on a disk. That was the common setup almost all distros defaulted to one and two decades ago.

Do you think these should be split up? Or should we just flip `default = false` ?
