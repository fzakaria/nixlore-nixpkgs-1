From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: added module
Date: Sun, 06 Oct 2024 13:43:20 +0000
Message-ID: <327137.rc1789093167@nixpkgs.nixlore.dev>
In-Reply-To: <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
References: <327137@nixpkgs.nixlore.dev> <327137.patch.5ec4e655d602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327137#discussion_r1789093167
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mindustry.nix b/nixos/modules/misc/mindustry.nix
> @@ -0,0 +1,41 @@
> [...]
> +        description = "Open ports in the firewall for the mindustry server";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mindustry = {
> +      enable = true;

Services are enabled by default. This should stay unset, so that users can disable them if needed.
```suggestion
```
