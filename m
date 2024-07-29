From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 20:41:43 +0000
Message-ID: <330917.rc1695866533@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695856355@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695856355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695866533
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      # Tick rate
> +      HZ_300 = unset;
> +      HZ_1000 = yes;
> +      HZ = freeform "1000";
> +
> +      # Requires override, `lib.mkOverride 60 freeform "320"` didn't work
> +      #NR_CPUS = freeform "320";

> `lib.mkOverride 60 freeform "320"` didn't work

Did you omit the parentheses? `lib.mkOverride 60 (freeform "320")`
