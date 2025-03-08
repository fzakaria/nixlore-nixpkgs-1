From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sat, 08 Mar 2025 19:18:40 +0000
Message-ID: <385106.rc1986138257@nixpkgs.nixlore.dev>
In-Reply-To: <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986138257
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

Not directly related but I just noticed while hacking on something else udev that this is missing the TEST line and therefore tries to write the queue/scheduler file of my nvme partitions too because they match the prefix.
