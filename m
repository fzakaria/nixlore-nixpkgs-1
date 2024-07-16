From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Tue, 16 Jul 2024 19:48:52 +0000
Message-ID: <323613.rc1679989137@nixpkgs.nixlore.dev>
In-Reply-To: <323613.patch.2d9a6864833e@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev> <323613.patch.2d9a6864833e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#discussion_r1679989137
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -94,10 +95,31 @@ in
> [...]
> +        if [ -e "/nix/var/nix/profiles/per-user/root/channels" ]; then
> +            warn "/nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled."
> +            explainChannelWarning=1
> +        fi
> +        getent passwd | while IFS=: read -r _ _ _ _ _ home _ ; do
> +            if [ -n  "$home" -a -e "$home/.nix-defexpr/channels" ]; then
> +                warn "$home/.nix-defexpr/channels exists, but channels have been disabled." 1>&2
> +                explainChannelWarning=1

This is set in a subshell so it will not be visible from outside the loop.
Flipping the redirect to be `while ... done < <(getent passwd)`, or using `shopt -s lastpipe` (bash-ism) should fix it.

Say, shouldn't ShellCheck have flagged this?
