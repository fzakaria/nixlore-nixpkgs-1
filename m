From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Thu, 04 Jan 2024 15:27:58 +0000
Message-ID: <276919.rc1441902072@nixpkgs.nixlore.dev>
In-Reply-To: <276919.patch.ae9b020c62c8@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev> <276919.patch.ae9b020c62c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#discussion_r1441902072
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -221,8 +221,19 @@ in
> [...]
> +                rmdir /var/db/dhcpcd
> +                chown -R dhcpcd:dhcpcd /var/lib/dhcpcd
> +              fi
> +            ''}";
> +
>              ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
>              ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
> +

Unrelated blank line.
