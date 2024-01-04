From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: support out-of-tree vhost-user drivers
Date: Thu, 04 Jan 2024 14:52:14 +0000
Message-ID: <277845.rc1441852392@nixpkgs.nixlore.dev>
In-Reply-To: <277845.patch.e81ec01c0045@nixpkgs.nixlore.dev>
References: <277845@nixpkgs.nixlore.dev> <277845.patch.e81ec01c0045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277845#discussion_r1441852392
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -502,6 +511,15 @@ in
> [...]
> +    systemd.tmpfiles.rules = let
> +      vhostUserCollection = pkgs.buildEnv {
> +        name = "vhost-user";
> +        paths = cfg.qemu.vhostUserPackages;
> +        pathsToLink = [ "/share/qemu/vhost-user" ];
> +      };
> +    in optional (cfg.qemu.vhostUserPackages != [ ])
> +    "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user";

```suggestion
      "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user";
```
