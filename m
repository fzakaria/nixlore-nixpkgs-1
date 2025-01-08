From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ejabberd: support rfc42 style options
Date: Wed, 08 Jan 2025 08:04:21 +0000
Message-ID: <312316.rc1906669711@nixpkgs.nixlore.dev>
In-Reply-To: <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
References: <312316@nixpkgs.nixlore.dev> <312316.patch.62fc8dbfb7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312316#discussion_r1906669711
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -1,25 +1,29 @@
> [...]
>      ${cfg.ctlConfig}
>    '';
>  
> -  ectl = ''${cfg.package}/bin/ejabberdctl ${lib.optionalString (cfg.configFile != null) "--config ${cfg.configFile}"} --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';
> -
> -  dumps = lib.escapeShellArgs cfg.loadDumps;
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;

Should this be `ejabberd.yml`?
