From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Thu, 13 Feb 2025 21:37:01 +0000
Message-ID: <373576.rc1955247696@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1955205894@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1955205894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1955247696
X-GitHub-Login: bjornfor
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

I would probably use xmlstarlet like above, but have it inject `@API_KEY@` into config.xml and then use `pkgs.replace-secret` to put the actual key into `@API_KEY@` inside config.xml.

(Maybe xmlstarlet can read values from files directly?)
