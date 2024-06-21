From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Fri, 21 Jun 2024 12:14:04 +0000
Message-ID: <302681.rc1648882922@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1629649171@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1629649171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1648882922
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -191,6 +176,100 @@ in
>          networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 139 445 ];
>          networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 137 138 ];
>        })
> -    ];
>  
> +      (lib.mkIf cfg.nmbd.enable {

From my point of view, I'm not sure it's worth it.

There was a common attr set before, however the configuration values of the 3 services is quite different between each.

That's why I split the configuration of each service in this PR.
