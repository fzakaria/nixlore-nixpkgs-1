From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add soapy remote service
Date: Sat, 05 Jul 2025 15:04:23 +0000
Message-ID: <422724.rc2187353544@nixpkgs.nixlore.dev>
In-Reply-To: <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev> <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724#discussion_r2187353544
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soapy-remote.nix b/nixos/modules/services/misc/soapy-remote.nix
> @@ -0,0 +1,47 @@
> [...]
> +      LimitRTPRIO = 99;
> +    };
> +    wantedBy = [ "multi-user.target" ];
> +  };
> +  config.networking.firewall = lib.mkIf cfg.openFirewall {
> +    allowedTCPPorts = [ cfg.port ];
> +    allowedUDPPorts = [ cfg.port ];
> +  };

These all should be behind `lib.mkIf cfg.enable`
