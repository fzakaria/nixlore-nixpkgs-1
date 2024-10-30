From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 20:02:45 +0000
Message-ID: <352300.rc1823317108@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823269547@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823269547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823317108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,114 @@
> [...]
> +        This service requires a kernel with the Sched-ext feature. Generally, kernel version 6.12 and later are supported. See
> +        [kernel documentation](https://www.kernel.org/doc/html/v6.12-rc1/scheduler/sched-ext.html#switching-to-and-from-sched-ext)
> +        for details.
> +        :::
> +      '';
> +    };
> +
> +    package = lib.mkOption {

Ah, sorry: the correct way is `lib.mkPackageOption pkgs "friendly name" { default = [ "scx" "full" ]; }`. Anyway, doesn’t matter.
