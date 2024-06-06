From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:19:32 +0000
Message-ID: <302681.rc1629649171@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629649171
X-GitHub-Login: SuperSandro2000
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

I think now got a lot of duplication. Maybe we could work with a common attrset instead?
