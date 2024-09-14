From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sat, 14 Sep 2024 21:23:15 +0000
Message-ID: <330708.rc1759826549@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1703133490@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1703133490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1759826549
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +          "${cfg.package}/bin/coolwsd-systemplate-setup"
> +          "/var/lib/cool/systemplate"
> +          "${cfg.package.libreoffice}/lib/collaboraoffice"
> +        ];
> +        RemainAfterExit = true;
> +        StateDirectory = "cool";
> +        Type = "oneshot";
> +        User = "cool";

`coolwsd-systemplate-setup.service` shares the same data dir as `coolwsd.service`. Yes, it is possible to use `DynamicUser = true`, but that would mean that systemd will move/chown the state dir back and forth.

I.e., after running `coolwsd-systemplate-setup.service`: `/var/lib/cool` is a symlink to `private/cool`, owned by `coolwsd-systemplate`.
Then after running `coolwsd.service`: `/var/lib/cool` is a directory owned by `cool`.

Could you please elaborate on why we might want `DynamicUser` here?
