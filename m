From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 22:56:41 +0000
Message-ID: <417435.rc2172959413@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.8879a065d772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172959413
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router/default.nix b/nixos/modules/services/home-automation/openthread-border-router/default.nix
> @@ -0,0 +1,313 @@
> [...]
> +          };
> +          wantedBy = [ "network-online.target" ];
> +          requires = [ "dbus.socket" ];
> +          after = [ "dbus.socket" ] ;
> +          
> +
> +          script = "${otbr}/bin/otbr-agent --rest-listen-address ${cfg.rest.listenAddress} --rest-listen-port ${builtins.toString cfg.rest.listenPort} --syslog-disable --verbose -d ${builtins.toString cfg.logLevel} -I ${threadInterface} -B ${accessInterface} ${radioURI} trel://${accessInterface}";
> +          postStart = lib.mkIf cfg.settingsScript.enable ''

The Thread Manamement Framework (TMF) lets you update the dataset configuration remotely. The leader can set a pending dataset at some time in the future and apply it automatically (if the user changes the channel, or network name, for example).  If the script runs automatically it'll revert those changes on start. You could gate the script based on the presence of files in `/var/lib/thread` (or whichever directory has been set as the storage area).
