From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:38:55 +0000
Message-ID: <338177.rc1771071334@nixpkgs.nixlore.dev>
In-Reply-To: <338177.rc1771042121@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.rc1771042121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771071334
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/quakejs.nix b/nixos/modules/services/web-servers/quakejs.nix
> @@ -0,0 +1,207 @@
> [...]
> +      virtualHosts =
> +        (lib.optionalAttrs cfg.enable {
> +          "http://${cfg.hostname}".extraConfig = ''
> +            reverse_proxy http://localhost:${toString cfg.settings.port}
> +          '';
> +        })
> +        // (lib.optionalAttrs cfg.content-server.enable {
> +          "http://${cfg.content-server.hostname}".extraConfig = ''

currently not supported, i'll add a comment about that with upstream issue link
