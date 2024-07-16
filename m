From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Tue, 16 Jul 2024 10:21:47 +0000
Message-ID: <316975.rc1679147836@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1679147836
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,201 @@
> [...]
> +              + " --application"
> +              + optionalString cfg.config.enable " -f ${configFile}"
> +            );
> +            Restart = "on-failure";
> +            RestartSec = 0;
> +            PrivateTmp = true;
> +          };
> +          wantedBy = mkIf cfg.autoStart [ "default.target" ];

I'm pretty sure that WiVRn starts the application service automatically once the server is ready
