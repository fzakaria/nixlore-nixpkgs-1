From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 16 Apr 2025 14:26:41 +0000
Message-ID: <398667.rc2047061432@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2047061432
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +      etc."headplane/config.yaml".source = "${settingsFile}";
> +    };
> +
> +    systemd.services.headplane-agent = mkIf cfg.agent.enable {
> +      description = "Headplane side-running agent";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "headplane.service" ];

This probably requires `"network-online.target" `.
