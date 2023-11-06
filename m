From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kavita: 0.7.1.4 -> 0.7.11.2
Date: Mon, 06 Nov 2023 15:11:25 +0000
Message-ID: <263649.rc1383491696@nixpkgs.nixlore.dev>
In-Reply-To: <263649.patch.5ea6877df46a@nixpkgs.nixlore.dev>
References: <263649@nixpkgs.nixlore.dev> <263649.patch.5ea6877df46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263649#discussion_r1383491696
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -46,18 +64,15 @@ in {
> [...]
> +        ${pkgs.replace-secret}/bin/replace-secret '@TOKEN@' \
> +          ''${CREDENTIALS_DIRECTORY}/token \
> +          '${cfg.dataDir}/config/appsettings.json'
>        '';
>        serviceConfig = {
>          WorkingDirectory = cfg.dataDir;
> -        ExecStart = "${lib.getExe cfg.package}";
> +        LoadCredential = [ "token:${cfg.tokenKeyFile}" ];

Nice
