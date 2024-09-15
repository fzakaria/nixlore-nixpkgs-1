From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 15 Sep 2024 03:46:13 +0000
Message-ID: <330708.rc1759957790@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1703133490@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1703133490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1759957790
X-GitHub-Login: Atemu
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

If there's state sharing, that's good enough of a reason not to use dynamic user.
