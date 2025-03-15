From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Sat, 15 Mar 2025 09:17:27 +0000
Message-ID: <385329.rc1996685136@nixpkgs.nixlore.dev>
In-Reply-To: <385329.patch.933f83521984@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.patch.933f83521984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1996685136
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

This is a pretty funky way of changing the priority of the default settings!

I guess the benefit is that the default gets documented in the generated docs? The downside is that the default value doesn't act like a real default, which may be surprising.

I'm not really sure what to think of it. Do we do this in other places in nixpkgs?
