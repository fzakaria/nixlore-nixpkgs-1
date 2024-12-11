From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Wed, 11 Dec 2024 18:14:16 +0000
Message-ID: <364239.rc1880686097@nixpkgs.nixlore.dev>
In-Reply-To: <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev> <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#discussion_r1880686097
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -250,69 +250,83 @@ in
> [...]
> -            # Move the new temporary /etc mount underneath the current /etc mount.
> -            #
> -            # This should eventually use util-linux to perform this move beneath,
> -            # however, this functionality is not yet in util-linux. See this
> -            # tracking issue: https://github.com/util-linux/util-linux/issues/2604
> -            ${pkgs.move-mount-beneath}/bin/move-mount --move --beneath $tmpEtcMount /etc
> +            # These don't exist yet when we're called by nixos-enter
> +            mkdir --parents /.rw-etc/upper /.rw-etc/work

Wouldn't this always create the `/.rw-etc` folder, even when `system.etc.overlay.mutable = false`? I have all of my systems on read-only `/etc` overlay and the folder doesn't exist there at all, maybe a check could be added so it's only created if `system.etc.overlay.mutable = true` to avoid creating unnecessary folders in the root. Also adding it here means the folder is now created in two places, in addition to inside the initrd: https://github.com/NixOS/nixpkgs/blob/a34c4b8e44635241508126bbd07a1f0219487e5a/nixos/modules/system/etc/etc-activation.nix#L122-L137
