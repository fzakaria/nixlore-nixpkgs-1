From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Thu, 03 Jul 2025 17:19:33 +0000
Message-ID: <421759.rc2183316340@nixpkgs.nixlore.dev>
In-Reply-To: <421759.patch.1fb02bc8f993@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev> <421759.patch.1fb02bc8f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#discussion_r2183316340
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -246,7 +258,13 @@ in
>        serviceConfig = {
>          User = "monero";
>          Group = "monero";
> -        ExecStart = "${lib.getExe' pkgs.monero-cli "monerod"} --config-file=${configFile} --non-interactive";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +        ExecStartPre = ''

It would probably be a good idea to set `umask 077` before creating the file, to lock it down.
Use a `preStart` to do that, so users can add extra commands without messing with the secrets substitution.
