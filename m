From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:13:45 +0000
Message-ID: <336849.rc1771215233@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1770723143@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1770723143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771215233
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,163 @@
> [...]
> +        RestrictRealtime = "yes";
> +        SystemCallFilter = "@system-service";
> +        CapabilityBoundingSet = "~CAP_KILL CAP_WAKE_ALARM CAP_IPC_LOC CAP_BPF CAP_LINUX_IMMUTABLE CAP_BLOCK_SUSPEND CAP_MKNOD";
> +      };
> +      # restart unit if config changed
> +      restartTriggers = [ config.environment.etc."pid-fan-settings.json".text ];
> +    };
> +    #sleep hook to restart the service as it breaks sometimes otherwise

In the past i shipped systemd units but i removed them when i integrated the flake as i want to properly package it. I will look into it though.
