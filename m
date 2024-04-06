From: "ICE-GB" <ICE-GB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davfs2: Convert extraConfig to freeform type (RFC42)
Date: Sat, 06 Apr 2024 03:44:02 +0000
Message-ID: <297014.rc1554516744@nixpkgs.nixlore.dev>
In-Reply-To: <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
References: <297014@nixpkgs.nixlore.dev> <297014.patch.8616aca59a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297014#discussion_r1554516744
X-GitHub-Login: ICE-GB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
> @@ -49,13 +57,46 @@ in
> [...]
> +        See {manpage}`davfs2.conf(5)` for available settings.
>        ''  ;
>      };
>    };
>  
>    config = mkIf cfg.enable {
> +
> +    warnings = lib.optional (cfg.extraConfig != null) ''

The default value above is `""`, this warning will always be displayed
