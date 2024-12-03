From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Tue, 03 Dec 2024 01:52:09 +0000
Message-ID: <361174.rc1866868443@nixpkgs.nixlore.dev>
In-Reply-To: <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev> <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#discussion_r1866868443
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -8,10 +8,21 @@ let
>      ${cfg.ctlConfig}
>    '';
>  
> -  ectl = ''${cfg.package}/bin/ejabberdctl ${lib.optionalString (cfg.configFile != null) "--config ${cfg.configFile}"} --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';
> +  package = cfg.package.override {
> +    withImagemagick = cfg.imagemagick;

Except this `imagemagick` fix is definitely needed
