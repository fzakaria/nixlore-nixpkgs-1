From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 07 Jul 2025 05:59:15 +0000
Message-ID: <262427.rc2189043157@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2189043157
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,435 @@
> [...]
> +        # Required to get the service to detect the homebridge install correctly
> +        UIX_BASE_PATH_OVERRIDE = "${cfg.userStoragePath}/homebridge-packages/homebridge-config-ui-x";
> +      };
> +
> +      path = with pkgs; [
> +        # Tools listed in homebridge's installation documentations:
> +        # https://github.com/homebridge/homebridge/wiki/Install-Homebridge-on-Arch-Linux
> +        nodejs_22

Humm... Can we  just use `nodejs` here as in not pinning to version 22?

Does it absolutely need version 22 or latest LTS 24 also work?
