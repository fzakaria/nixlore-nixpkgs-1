From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Tue, 16 Jul 2024 20:02:07 +0000
Message-ID: <323613.rc1680002420@nixpkgs.nixlore.dev>
In-Reply-To: <323613.rc1679989137@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev> <323613.rc1679989137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#discussion_r1680002420
X-GitHub-Login: roberth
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

Shellcheck caught it too, but thank you for spotting this!
