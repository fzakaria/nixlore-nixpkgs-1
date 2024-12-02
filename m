From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Mon, 02 Dec 2024 19:08:27 +0000
Message-ID: <361174.rc1866464874@nixpkgs.nixlore.dev>
In-Reply-To: <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev> <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#discussion_r1866464874
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -8,10 +8,13 @@ let
>      ${cfg.ctlConfig}
>    '';
>  
> -  ectl = ''${cfg.package}/bin/ejabberdctl ${lib.optionalString (cfg.configFile != null) "--config ${cfg.configFile}"} ${lib.optionalString (cfg.configDir != null) "--config-dir ${lib.escapeShellArg cfg.configDir}"} --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';

Wow. Git is terrible at diffing.
