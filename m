From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Sun, 16 Mar 2025 17:00:40 +0000
Message-ID: <385329.rc1997662256@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1996685136@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1996685136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1997662256
X-GitHub-Login: drupol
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

This is something that has been suggested by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1995546443. I didn't know that trick. I made a quick search in `nixpkgs` and something similar is done in `nixos/paperless` too.
