From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Thu, 23 May 2024 06:32:49 +0000
Message-ID: <312316.rc1611079634@nixpkgs.nixlore.dev>
In-Reply-To: <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1611079634
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -12,6 +12,7 @@ let
>    '';
>  
>    settingsFormat = pkgs.formats.yaml {};
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;
>  
>    ectl = ''${cfg.package}/bin/ejabberdctl --config "${cfg.configFile}" --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';

Just have to remember to replace `cfg.configFile` with `configFile` when the former is removed, otherwise LGTM
