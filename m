From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Sat, 09 Nov 2024 18:08:32 +0000
Message-ID: <336849.rc1835481519@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1835481519
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,188 @@
> [...]
> +        RestrictNamespaces = "~user pid net uts mnt";
> +        ProtectKernelModules = "yes";
> +        RestrictRealtime = "yes";
> +        SystemCallFilter = "@system-service";
> +        CapabilityBoundingSet = "~CAP_KILL CAP_WAKE_ALARM CAP_IPC_LOC CAP_BPF CAP_LINUX_IMMUTABLE CAP_BLOCK_SUSPEND CAP_MKNOD";
> +      };
> +      # restart unit if config changed
> +      restartTriggers = [ config.environment.etc."pid-fan-settings.json".text ];

```suggestion
      restartTriggers = [ config.environment.etc."pid-fan-settings.json".source ];
```
Is what other modules do.
