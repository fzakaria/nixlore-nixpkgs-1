From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: only create /etc/samba/smb.conf when samba is enabled
Date: Mon, 03 Jun 2024 19:17:52 +0000
Message-ID: <302645.rc1624933338@nixpkgs.nixlore.dev>
In-Reply-To: <302645.rc1623586768@nixpkgs.nixlore.dev>
References: <302645@nixpkgs.nixlore.dev> <302645.rc1623586768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302645#discussion_r1624933338
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -201,14 +201,10 @@ in
> [...]
> -        environment.etc."samba/smb.conf".source = mkOptionDefault (
> -          if cfg.enable then configFile
> -          else pkgs.writeText "smb-dummy.conf" "# Samba is disabled."
> -        );
>        }
>  
>        (mkIf cfg.enable {
> +        environment.etc."samba/smb.conf".source = mkOptionDefault configFile;

No, what's currently there seems more correct to me. You should be able to overwrite etc files in your system configuration.
