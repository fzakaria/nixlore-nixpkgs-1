From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:29:13 +0000
Message-ID: <265857.rc1384705298@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384705298
X-GitHub-Login: SuperSandro2000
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

Either we do not open the firewall automatically, do we? Then this should be fine, I guess.
