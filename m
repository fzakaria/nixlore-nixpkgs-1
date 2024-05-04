From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sat, 04 May 2024 17:10:52 +0000
Message-ID: <309068.rc1590031582@nixpkgs.nixlore.dev>
In-Reply-To: <309068.patch.21ab17debeab@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev> <309068.patch.21ab17debeab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#discussion_r1590031582
X-GitHub-Login: flokli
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

This is for the dbus implementation, not the dbus-broker implementation. Please add here (and further down) a comment stating this is a hack due to our activation script misbehaving when switching back and forth.
