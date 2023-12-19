From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Tue, 19 Dec 2023 21:07:30 +0000
Message-ID: <273234.rc1431939353@nixpkgs.nixlore.dev>
In-Reply-To: <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev> <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#discussion_r1431939353
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -45,9 +61,10 @@ in
>            proxy_pass_request_body           off;
>          '';
>        };
> -      locations."/".extraConfig = ''
> +      "@redirectToAuth2ProxyLogin".return = "307 https://${cfg.domain}/oauth2/start?rd=$scheme://$host$request_uri";

The naming of the location doesn't seem right. More importantly, does this not mean only https is supported?
