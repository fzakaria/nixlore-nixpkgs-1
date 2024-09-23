From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 10:01:38 +0000
Message-ID: <336849.rc1771104970@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1770723143@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1770723143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771104970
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

The issue arises from suspend writing to the `pwm_enable` file in the sysfs. The only way to fix it upstream i can think of would be to write to `pwm_enable` every time before writing to the `pwm` file which would could increase the time spent in kernel-space substantially as the I2C interface of most controllers is really slow (a write takes up to 150µs from what i could measure).

Having a sleep hook is more elegant compared to that and also prevents a large ramp-up when exiting suspend if the fans where running on max before entering suspend.
