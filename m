From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Tue, 21 May 2024 07:31:19 +0000
Message-ID: <312316.rc1607785700@nixpkgs.nixlore.dev>
In-Reply-To: <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1607785700
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -11,10 +11,16 @@ let
> [...]
>  
> -  ectl = ''${cfg.package}/bin/ejabberdctl ${optionalString (cfg.configFile != null) "--config ${cfg.configFile}"} --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';
> +  settingsFormat = pkgs.formats.yaml {};
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;
>  
> -  dumps = lib.escapeShellArgs cfg.loadDumps;
> +  ectl = ''${cfg.package}/bin/ejabberdctl --config "${
> +      if (cfg.configFile != null)

Why not just set the default value of `configFile` to `settingsFormat.generate "config.yaml" cfg.settings`? Also, `configFile` is kind of redundant with `settings` anyway
