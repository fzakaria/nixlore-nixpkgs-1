From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: only create /etc/samba/smb.conf when samba is enabled
Date: Mon, 08 Apr 2024 20:21:38 +0000
Message-ID: <302645.rc1556394139@nixpkgs.nixlore.dev>
In-Reply-To: <302645.patch.46db91c0d789@nixpkgs.nixlore.dev>
References: <302645@nixpkgs.nixlore.dev> <302645.patch.46db91c0d789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302645#discussion_r1556394139
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -201,14 +201,14 @@ in
> [...]
> +      }
> +
> +      (mkIf cfg.enable {
>          # Always provide a smb.conf to shut up programs like smbclient and smbspool.
>          environment.etc."samba/smb.conf".source = mkOptionDefault (
>            if cfg.enable then configFile
>            else pkgs.writeText "smb-dummy.conf" "# Samba is disabled."
>          );

I don't think this change was erroneous, after all if we remove the new duplicate `cfg.enable` we end up with an incorrect comment
```suggestion
        environment.etc."samba/smb.conf".source = mkOptionDefault configFile;
```

This suggest to me that 7435db4f898233f9615b7818c07bbbcf30d44d63 was a fix for dead-code due to incorrect nesting.
