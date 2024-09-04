From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Wed, 04 Sep 2024 19:37:10 +0000
Message-ID: <302681.rc1744319404@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1742585570@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1742585570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1744319404
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -3,232 +3,162 @@
> [...]
> +      This is part of the general move to use structured settings instead of raw
> +      text for config as introduced by RFC0042:
> +      https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "samba" "extraConfig" ] "Use services.samba.settings instead.")
> +    (lib.mkRenamedOptionModule [ "services" "samba" "invalidUsers" ] [ "services" "samba" "settings" "global" "invalid users" ])
> +    (lib.mkRenamedOptionModule [ "services" "samba" "securityType" ] [ "services" "samba" "settings" "global" "security type" ])
> +    (lib.mkRemovedOptionModule [ "services" "samba" "shares" ] "Use services.samba.settings instead.")

Thank you so much for the review @bachp! 

You're right! I changed that line to mkRenamedOptionModule.
