From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Simpler windows dual booting
Date: Fri, 11 Oct 2024 08:56:50 +0000
Message-ID: <344327.rc1796651432@nixpkgs.nixlore.dev>
In-Reply-To: <344327.rc1796280679@nixpkgs.nixlore.dev>
References: <344327@nixpkgs.nixlore.dev> <344327.rc1796280679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344327#discussion_r1796651432
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -349,6 +380,82 @@ in {
> [...]
> +            description = ''
> +              The title of the boot menu entry.
> +            '';
> +          };
> +
> +          sortKey = mkOption {
> +            type = types.str;
> +            default = "o_windows_${config._module.args.name}";

Ahh, that's much nicer, I didn't know this was an option. Fixed it!
