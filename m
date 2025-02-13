From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Thu, 13 Feb 2025 21:12:07 +0000
Message-ID: <373576.rc1955219675@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1955205894@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1955205894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1955219675
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -52,11 +134,19 @@ in
> [...]
>          Group = cfg.group;
> +        EnvironmentFile = cfg.environmentFiles;
> +        LoadCredential = lib.optional (cfg.apiKeyFile != null) "SONARR__AUTH__APIKEY:${cfg.apiKeyFile}";
> +        ExecStartPre = lib.optionalString (cfg.apiKeyFile != null) pkgs.writeShellScript "sonarr-apikey" ''
> +          if [ ! -s config.xml ]; then
> +            echo '<?xml version="1.0" encoding="UTF-8"?><Config><ApiKey></ApiKey></Config>' > "${cfg.dataDir}/config.xml"
> +          fi
> +          ${lib.getExe pkgs.xmlstarlet} ed -L -u "/Config/ApiKey" -v "$(${config.systemd.package}/bin/systemd-creds cat SONARR__AUTH__APIKEY)" "${cfg.dataDir}/config.xml"

@bjornfor please help me out.

I have two options: set it as env-var (`SONARR__AUTH__APIKEY`) or replace it in the config file (`config.xml`). These are my two options. How would I prevent process listing?
