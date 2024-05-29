From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 May 2024 14:10:52 +0000
Message-ID: <270727.rc1618965474@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1618927837@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1618927837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1618965474
X-GitHub-Login: nikstur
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

See https://github.com/NixOS/nixpkgs/pull/314901#pullrequestreview-2080570524

You cannot have immutable users with a mutable /etc with this implementation.
