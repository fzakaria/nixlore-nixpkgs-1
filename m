From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Thu, 11 Apr 2024 18:30:44 +0000
Message-ID: <296691.rc1561476558@nixpkgs.nixlore.dev>
In-Reply-To: <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev> <296691.patch.a8038698d3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#discussion_r1561476558
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -292,7 +301,14 @@ in
> [...]
> -            resticCmd = "${backup.package}/bin/restic${extraOptions}";
> +            inhibitCmd = concatStringsSep " " [
> +              "${pkgs.systemd}/bin/systemd-inhibit"
> +              "--mode='block'"
> +              "--who='restic'"
> +              "--what='sleep'"
> +              "--why='Scheduled backup ${name}' "
> +            ];

Why split the string beforhand?
```suggestion
            inhibitCmd = "${pkgs.systemd}/bin/systemd-inhibit --mode='block' --who='restic' --what='sleep' --why='Scheduled backup ${name}' ";
```
