From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 18:04:49 +0000
Message-ID: <296867.rc1529024809@nixpkgs.nixlore.dev>
In-Reply-To: <296867.rc1529004525@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.rc1529004525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529024809
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -85,6 +101,31 @@ let
> [...]
> +      SCHEDSTATS                       = yes;
> +
> +      # Enable thermal interface netlink API
> +      THERMAL_NETLINK                  = whenAtLeast "5.9" yes;
> +
> +      # Prefer power-efficient workqueue implementation to per-CPU workqueues,
> +      # which is slightly slower, but improves battery life.
> +      # This can be disabled at runtime to get performance back,

After changing it to yes using the kernel parameter on my current system:
```
aloisw@genesis ~> echo n | doas tee /sys/module/workqueue/parameters/power_efficient
tee: /sys/module/workqueue/parameters/power_efficient: Permission denied
n
aloisw@genesis ~ [0|1]> cat /sys/module/workqueue/parameters/power_efficient
Y
```
