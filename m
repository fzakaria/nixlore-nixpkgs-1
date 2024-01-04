From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Thu, 04 Jan 2024 17:39:58 +0000
Message-ID: <276919.rc1442074656@nixpkgs.nixlore.dev>
In-Reply-To: <276919.rc1441904029@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev> <276919.rc1441904029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#discussion_r1442074656
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -221,8 +221,19 @@ in
> [...]
>              RuntimeDirectory = "dhcpcd";
> +
> +            ExecStartPre = "+${pkgs.writeShellScript "migrate-dhcpcd" ''
> +              # migrate from old database directory
> +              if test -d /var/db/dhcpcd; then
> +                mv /var/db/dhcpcd/* -t /var/lib/dhcpcd
> +                rmdir /var/db/dhcpcd
> +                chown -R dhcpcd:dhcpcd /var/lib/dhcpcd

Yes, it works: the trick is the `+` at the beginning. (See "Table 2. Special executable prefixes" in `systemd.service(5)`)
