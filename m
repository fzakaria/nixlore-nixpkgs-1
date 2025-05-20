From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 09:08:25 +0000
Message-ID: <407981.rc2097438453@nixpkgs.nixlore.dev>
In-Reply-To: <407981.rc2097345666@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.rc2097345666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097438453
X-GitHub-Login: lukaswrz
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

I think it makes sense to keep it. It's not necessarily important for startup, but it probably makes sense for service ordering at shutdown. To quote [systemd's documentation](https://systemd.io/NETWORK_ONLINE/#network-management-services-networktarget):

> Its primary purpose is for ordering things properly at shutdown: since the shutdown ordering of units in systemd is the reverse of the startup ordering, any unit that has `After=network.target` can be sure that it is *stopped* before the network is shut down when the system is going down. This allows services to cleanly terminate connections before going down, instead of losing ongoing connections leaving the other side in an undefined state.

As an example within nixpkgs, the `services.nginx` module also uses `network.target`: https://github.com/NixOS/nixpkgs/blob/4c02c43a427caaa12ed7d923c3136d69b078675c/nixos/modules/services/web-servers/nginx/default.nix#L1485
