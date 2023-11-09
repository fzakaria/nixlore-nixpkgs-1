From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 09 Nov 2023 11:52:38 +0000
Message-ID: <261750.rc1387895782@nixpkgs.nixlore.dev>
In-Reply-To: <261750.rc1373547881@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.rc1373547881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1387895782
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -1,29 +1,42 @@
> [...]
> +, libargon2
> +, lsof
>  , util-linux
>  , e2fsprogs
> -, sudo
> +, testers
> +, nix-update-script
> +, sudoPath ? "/run/wrappers/bin/sudo"

@pbsds Hello. Thanks for the review.
Do you have any ideas about the best way to solve this problem?

I don't have any other options apart from allowing the user to override the `sudoPath` attribute according to their system.

An another option could be also to remove this `sudoPath` attribute and the sudo buildInput, but this would make installation of the `tomb` package conditional on the presence of the sudo binary in its PATH.

Do you have any idea?
