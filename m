From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 17 Jun 2024 20:51:16 +0000
Message-ID: <308720.rc1643417018@nixpkgs.nixlore.dev>
In-Reply-To: <308720.rc1642933727@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.rc1642933727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1643417018
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,124 @@
> [...]
> +      {
> +        assertion = if cfg.openFirewall then (cfg.settings ? PIXIVFE_PORT) else true;
> +        message = ''
> +          PIXIVFE_PORT must be specified for NixOS to open a port.
> +
> +          See https://pixivfe.pages.dev/environment-variables/ for more information.
> +        '';
> +      }

Then the user will still have a port open even when using PIXIVFE_UNIXSOCKET

```sh
$ PIXIVFE_PORT=3000 PIXIVFE_UNIXSOCKET=/tmp/pixivfe.socket result/bin/pixivfe
2024/06/18 04:47:58 PixivFE v2.6
2024/06/18 04:47:58 Set TCP port to: 3000 # it is still open!
2024/06/18 04:47:58 Set UNIX socket path to: /tmp/pixivfe.socket
````
