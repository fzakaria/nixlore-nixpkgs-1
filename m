From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Sun, 10 Mar 2024 21:41:34 +0000
Message-ID: <294754.rc1518989838@nixpkgs.nixlore.dev>
In-Reply-To: <294754.rc1518988938@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev> <294754.rc1518988938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#discussion_r1518989838
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -164,7 +164,9 @@ in
>          "network-online.target"
>          "lxcfs.service"
>          "incus.socket"
> -      ];
> +      ]
> +        ++ lib.optional config.virtualisation.vswitch.enable "ovs-vswitchd.service";
> +
>        requires = [

OK, added.
