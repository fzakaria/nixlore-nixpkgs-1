From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 May 2024 13:50:01 +0000
Message-ID: <270727.rc1618927837@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1618927837
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -1,12 +1,96 @@
> [...]
> +          message = "`system.etc.overlay.mutable = false` requires `systemd.sysusers.enable`";
> +        }
> +        {
> +          assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.6";
> +          message = "`system.etc.overlay.enable requires a newer kernel, at least version 6.6";
> +        }
> +        {
> +          assertion = config.systemd.sysusers.enable -> (config.users.mutableUsers == config.system.etc.overlay.mutable);

This assertion might be wrong. It triggers with:
```nix
systemd.sysusers.enable = true;
users.mutableUsers = false;
system.etc.overlay.mutable = true;
```

Which seems like it shouldn't be an issue.
