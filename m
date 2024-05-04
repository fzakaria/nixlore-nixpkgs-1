From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sat, 04 May 2024 19:56:56 +0000
Message-ID: <309068.rc1590111903@nixpkgs.nixlore.dev>
In-Reply-To: <309068.rc1590031582@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev> <309068.rc1590031582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#discussion_r1590111903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -147,6 +147,9 @@ in
>        };
>  
>        systemd.services.dbus = {
> +        aliases = [
> +          "dbus-broker.service"

Its actually in both cases helping to prevent the issue but for dbus-broker is has a real reason, that other units can just depend on dbus.
