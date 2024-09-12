From: "parkerhoyes" <parkerhoyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Thu, 12 Sep 2024 19:28:03 +0000
Message-ID: <339310.rc1757472074@nixpkgs.nixlore.dev>
In-Reply-To: <339310.rc1757352626@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev> <339310.rc1757352626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#discussion_r1757472074
X-GitHub-Login: parkerhoyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -198,6 +198,7 @@ in
>              IOSchedulingClass = cfg.daemonIOSchedClass;
>              IOSchedulingPriority = cfg.daemonIOSchedPriority;
>              LimitNOFILE = 1048576;
> +            Delegate = "yes";

Making it conditional on `use-cgroups` would be acceptable, although as far as I can tell from the [documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html#Delegate=), `Delegate` is specific to cgroups and shouldn't affect anything else.
