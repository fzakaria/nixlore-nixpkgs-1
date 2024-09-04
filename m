From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: use the new tmpfiles options to create tmpfiles config
Date: Wed, 04 Sep 2024 11:15:55 +0000
Message-ID: <339503.rc1743568690@nixpkgs.nixlore.dev>
In-Reply-To: <339503.patch.d558554243bc@nixpkgs.nixlore.dev>
References: <339503@nixpkgs.nixlore.dev> <339503.patch.d558554243bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339503#discussion_r1743568690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -205,11 +205,12 @@ in
> [...]
>        boot.initrd.systemd = {
>          contents = {
> -          "/etc/tmpfiles.d/resolv.conf".text =
> -            "L /etc/resolv.conf - - - - /run/systemd/resolve/stub-resolv.conf";
>            "/etc/systemd/resolved.conf".text = resolvedConf;
>          };
>  
> +        tmpfiles.settings.resolvconf."/etc/resolv.conf".L.argument =

the name could be confusing because of resolvconf actually exists and is a different file
