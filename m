From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:30:05 +0000
Message-ID: <417435.rc2170470226@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170470226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +          after = [ "dbus.socket" ] ;
> +          
> +
> +          script = "${otbr}/bin/otbr-agent --rest-listen-address ${cfg.rest.listenAddress} --rest-listen-port ${builtins.toString cfg.rest.listenPort} --syslog-disable --verbose -d ${builtins.toString cfg.logLevel} -I ${threadInterface} -B ${accessInterface} ${radioURI} trel://${accessInterface}";
> +          postStart = lib.mkIf cfg.settingsScript.enable ''
> +          ${lib.getExe pkgs.expect} -f  ${./openthread-border-router-setup.exp} ${otctl} ${dataset.networkName} ${dataset.panID} ${dataset.extendedPanID} ${
> +            if dataset.networkKeyFile == null then "null" else dataset.networkKeyFile
> +          } ${dataset.commissionerCredentialFile} ${dataset.meshLocalPrefix} ${dataset.channelMask} ${builtins.toString dataset.channel} ${builtins.toString dataset.wakeUpChannel} ${dataset.threadDomain}

Please use `serviceConfig.ExecStart` and `ExecStartPost` instead.

Use lists to properly tokenize commandlines and `utils.escapeSystemExecArgs` to escape user input.
