From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sat, 08 Mar 2025 18:47:18 +0000
Message-ID: <385106.rc1986133324@nixpkgs.nixlore.dev>
In-Reply-To: <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986133324
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
> @@ -121,19 +137,33 @@ in
> [...]
> +                  ++ optional (
> +                    cfg.defaultSchedulerExclude != null
> +                  ) ''KERNEL!="${escape cfg.defaultSchedulerExclude}"''
> +                  ++ [
> +                    ''TEST=="queue/scheduler"''
> +                    ''ATTR{queue/scheduler}="${escape cfg.defaultScheduler}"''
> +                  ]
> +                )

Nit: I found this code very hard to follow with the nested optionals.

I also noticed that it's repeated; the first three elements are the same. Perhaps they could be extracted into a constant and then simply applied something like this:

```Nix
header ++ optionals (cfg...) [ ... ]
```
