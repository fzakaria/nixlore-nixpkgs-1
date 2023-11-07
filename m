From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 15:29:29 +0000
Message-ID: <265857.rc1385109315@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384705298@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384705298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1385109315
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -235,6 +304,16 @@ in
>        '';
>      };
>  
> +    address = lib.mkOption {
> +      type = types.str;
> +      # default from https://github.com/iv-org/invidious/blob/master/config/config.example.yml
> +      default = if cfg.nginx.enable then "127.0.0.1" else "0.0.0.0";

We're not automatically opening the firewall in this module, no. This is mostly just a convenience option to set `cfg.settings.host_binding` correctly while still allowing exposing Invidious directly without nginx. This also allows for weird setups (like I'm using myself ^^) where Invidious is listening on a different localhost IP like 127.0.90.4.
