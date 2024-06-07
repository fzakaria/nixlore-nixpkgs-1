From: "masozzi" <masozzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Fri, 07 Jun 2024 08:40:43 +0000
Message-ID: <310088.rc1630854631@nixpkgs.nixlore.dev>
In-Reply-To: <310088.rc1628247978@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev> <310088.rc1628247978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#discussion_r1630854631
X-GitHub-Login: masozzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
> @@ -51,16 +51,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # /run/current-system/sw/share
> +  postInstall = ''
> +    substituteInPlace $out/etc/default/lxc --replace "$out/etc/default" "/etc/default"
> +    substituteInPlace $out/libexec/lxc/lxc-net --replace "$out/etc/default" "/etc/default"
> +
> +    substituteInPlace $out/share/lxc/templates/lxc-download --replace "$out/share" "/run/current-system/sw/share"

This is because, when you create a container, the container config file need to reference those config files. With future updates, the store path will change and so the old one won't work anymore, unless the user change the paths manually.

For example, the following configs are from one of my container:
```
lxc.include = /run/current-system/sw/share/lxc/config/common.conf
lxc.include = /run/current-system/sw/share/lxc/config/userns.conf
```
If instead of `/run/current-system/sw/share` we had the store path, the next time package updates the container won't be able to start. This exact case happened to me while testing the changes.
