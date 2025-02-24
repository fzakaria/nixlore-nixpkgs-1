From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Mon, 24 Feb 2025 06:58:13 +0000
Message-ID: <384588.rc1967110945@nixpkgs.nixlore.dev>
In-Reply-To: <384588.patch.d0d4a8cab96e@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.patch.d0d4a8cab96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1967110945
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1281,7 +1281,7 @@ let
>          LIRC = yes;
>  
>          SCHED_CORE = whenAtLeast "5.14" yes;
> -        SCHED_CLASS_EXT = whenAtLeast "6.12" yes;
> +        SCHED_CLASS_EXT = whenAtLeast "6.12" (whenPlatformHasEBPFJit yes);

These LGTM.
