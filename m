From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Fri, 13 Sep 2024 08:31:05 +0000
Message-ID: <339310.rc1758430394@nixpkgs.nixlore.dev>
In-Reply-To: <339310.rc1757352626@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev> <339310.rc1757352626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#discussion_r1758430394
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -198,6 +198,7 @@ in
>              IOSchedulingClass = cfg.daemonIOSchedClass;
>              IOSchedulingPriority = cfg.daemonIOSchedPriority;
>              LimitNOFILE = 1048576;
> +            Delegate = "yes";

That feature can also be automatically enabled, making the detection logic a bit tricky at Nix eval time:
https://github.com/NixOS/nix/blob/46339db18db562607977523aa8cb552a1e9b08d3/src/libstore/globals.hh#L497-L498
