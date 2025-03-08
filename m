From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Sat, 08 Mar 2025 20:58:53 +0000
Message-ID: <385106.rc1986154159@nixpkgs.nixlore.dev>
In-Reply-To: <385106.rc1986133324@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.rc1986133324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1986154159
X-GitHub-Login: illdefined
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

I moved the rule construction into a `udevRule` function to make the code easier to understand.
