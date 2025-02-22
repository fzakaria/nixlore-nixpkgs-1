From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Sat, 22 Feb 2025 19:14:03 +0000
Message-ID: <373576.rc1966583178@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1966479556@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1966479556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1966583178
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -52,11 +152,20 @@ in
> [...]
> +      environment = settingsEnvVars;
>        serviceConfig = {
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> +        EnvironmentFile = cfg.environmentFiles;
> +        LoadCredential = lib.optional (cfg.apiKeyFile != null) "SONARR__AUTH__APIKEY:${cfg.apiKeyFile}";
> +        ExecStartPre = lib.optionalString (cfg.apiKeyFile != null) pkgs.writeShellScript "sonarr-apikey" ''

@K900 thanks for reverting. I a a bit surprised why this happened.
