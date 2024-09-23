From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 10:53:59 +0000
Message-ID: <336849.rc1771190151@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1770723143@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1770723143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771190151
X-GitHub-Login: SigmaSquadron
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

I see. Still, as you are the upstream developer, I'd rather see these systemd services be included in your package, and added to the module with `systemd.packages`. This is a non-blocking best-practices nit though. If this will take too long, leave it for a follow-up PR and mark this comment as resolved.
