From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.pam: remove `with lib;`
Date: Wed, 21 Aug 2024 22:14:38 +0000
Message-ID: <336404.rc1725817677@nixpkgs.nixlore.dev>
In-Reply-To: <336404.patch.e32ec19edfbd@nixpkgs.nixlore.dev>
References: <336404@nixpkgs.nixlore.dev> <336404.patch.e32ec19edfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336404#discussion_r1725817677
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1386,9 +1382,9 @@ in
>            More information can be found [here](https://developers.yubico.com/yubico-pam/).
>          '';
>        };
> -      control = mkOption {
> +      control = lib.mkOption {
>          default = "sufficient";
> -        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
> +        type = lib.types.enum [ "required" "requisite" "sufficient" "lib.optional" ];

this is not right
