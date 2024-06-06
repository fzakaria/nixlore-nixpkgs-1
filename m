From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:10:36 +0000
Message-ID: <302681.rc1629631476@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629631476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -67,6 +44,19 @@ in
> [...]
> +      This is part of the general move to use structured settings instead of raw
> +      text for config as introduced by RFC0042:
> +      https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "samba" "extraConfig" ] "Use services.samba.settings instead.")
> +    (lib.mkRemovedOptionModule [ "services" "samba" "invalidUsers" ] ''Use services.samba.settings.global."invalid users" instead.'')
> +    (lib.mkRemovedOptionModule [ "services" "samba" "securityType" ] ''Use services.samba.settings.global."security type" instead.'')
> +    (lib.mkRemovedOptionModule [ "services" "samba" "shares" ] "Use services.samba.settings instead.")

Is the format of those similar? if so we could use mkRenamedOption
