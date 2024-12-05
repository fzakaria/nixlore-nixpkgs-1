From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 16:07:50 +0000
Message-ID: <353651.rc1871660639@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1871648400@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1871648400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871660639
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +        RuntimeDirectory = "conduwuit";
> +        RuntimeDirectoryMode = "0750";
> +
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = 10;
> +        TimeoutStopSec = "4m";
> +        TimeoutStartSec = "4m";

It looks like this is [what our service sets](https://github.com/girlbossceo/conduwuit/blob/main/arch/conduwuit.service#L55-L56) as well which was inspiration for the majority of this systemd unit, but maybe it should be lowered yes. Maybe the defaults (removing these options) should be fine.
