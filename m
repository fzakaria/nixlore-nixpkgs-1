From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Sun, 10 Aug 2025 11:40:15 +0000
Message-ID: <340170.rc2265244072@nixpkgs.nixlore.dev>
In-Reply-To: <340170.rc2051717702@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev> <340170.rc2051717702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#discussion_r2265244072
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -320,6 +320,15 @@ with lib;
>        '';
>      };
>  
> +    extraConfigForceSSL = mkOption {

Well and that's fine if it's extra configuration affecting a certain component. But here we have something called `forceSSLExtraConfig` that will apply in the __non-TLS__ case. If we merge it, this _will_ end up in some kind of "WTF-moments when doing Nix" list in the future.
