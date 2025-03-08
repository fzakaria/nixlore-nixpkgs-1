From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sat, 08 Mar 2025 19:19:06 +0000
Message-ID: <385106.rc1986138343@nixpkgs.nixlore.dev>
In-Reply-To: <385106.rc1986138257@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.rc1986138257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986138343
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
> @@ -121,19 +137,33 @@ in
> [...]
> +                    ''ATTR{queue/rotational}=="1"''
> +                    ''TEST=="queue/scheduler"''
> +                    ''ATTR{queue/scheduler}="${escape cfg.defaultSchedulerRotational}"''
> +                  ]
> +                )
>                  ++ mapAttrsToList (name: sched: [
>                    ''SUBSYSTEM=="block"''
>                    ''ACTION=="add|change"''

```
Mar 08 20:16:54 THESEUS (udev-worker)[3361075]: nvme0n1p2: /nix/store/zn67bpikmjgjdx3c2nc1i90l2di9176a-udev-rules/98-block-io-scheduler.rules:4 Failed to write ATTR{/sys/devices/pci0000:00/0000:00:02.4/0000:02:00.0/nvme/nvme0/nvme0n1/nvme0n1p2/queue/scheduler}="mq-deadline", ignoring: No such file or directory
Mar 08 20:16:54 THESEUS (udev-worker)[3361059]: nvme0n1p3: /nix/store/zn67bpikmjgjdx3c2nc1i90l2di9176a-udev-rules/98-block-io-scheduler.rules:4 Failed to write ATTR{/sys/devices/pci0000:00/0000:00:02.4/0000:02:00.0/nvme/nvme0/nvme0n1/nvme0n1p3/queue/scheduler}="mq-deadline", ignoring: No such file or directory
Mar 08 20:16:54 THESEUS (udev-worker)[3361096]: nvme0n1p1: /nix/store/zn67bpikmjgjdx3c2nc1i90l2di9176a-udev-rules/98-block-io-scheduler.rules:4 Failed to write ATTR{/sys/devices/pci0000:00/0000:00:02.4/0000:02:00.0/nvme/nvme0/nvme0n1/nvme0n1p1/queue/scheduler}="mq-deadline", ignoring: No such file or directory
```
