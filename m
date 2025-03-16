From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Sun, 16 Mar 2025 17:25:43 +0000
Message-ID: <385329.rc1997666822@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1996685136@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1996685136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1997666822
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/orthanc.nix b/nixos/modules/services/misc/orthanc.nix
> @@ -0,0 +1,134 @@
> [...]
> +          This adds `services.orthanc.settings.HttpPort` to `networking.firewall.allowedTCPPorts`.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.orthanc.settings = options.services.orthanc.settings.default;

OK, I think it's fine probably, it just struck me as unusual
