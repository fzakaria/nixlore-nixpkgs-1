From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 08:34:13 +0000
Message-ID: <407981.rc2097345666@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097345666
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,159 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd = {
> +      services.filebrowser = {
> +        after = [ "network.target" ];

Is this actually needed? AFAIK this is rarely useful, since this target merely indicates that network config was started, not that the machine has obtained any addresses or that any interfaces have been created
