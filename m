From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2raya: fix nftables support
Date: Wed, 03 Apr 2024 03:10:35 +0000
Message-ID: <301084.rc1548853642@nixpkgs.nixlore.dev>
In-Reply-To: <301084.patch.865f976ddd33@nixpkgs.nixlore.dev>
References: <301084@nixpkgs.nixlore.dev> <301084.patch.865f976ddd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301084#discussion_r1548853642
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -42,7 +42,7 @@ with lib;
>          };
>  
>          wantedBy = [ "multi-user.target" ];
> -        path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality
> +        path = with pkgs; [ iptables bash iproute2 ] ++ lib.optional nftablesEnabled nftables; # required by v2rayA TProxy functionality

The use of with here is not very good. ~~Also, should it be `optionals`?~~
