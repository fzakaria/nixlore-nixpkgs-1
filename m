From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Fri, 22 Dec 2023 21:16:03 +0000
Message-ID: <275484.rc1435349868@nixpkgs.nixlore.dev>
In-Reply-To: <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev> <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#discussion_r1435349868
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -235,9 +235,9 @@ with lib;
>          which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;`
>          and activate the QUIC transport protocol
>          `services.nginx.virtualHosts.<name>.quic = true;`.
> -        Note that HTTP/3 support is experimental and
> -        *not* yet recommended for production.
> +        Note that HTTP/3 support is experimental and *not* yet recommended for production.
>          Read more at https://quic.nginx.org/
> +        It is also recommended manually add advertise the HTTP/3 availability to the location blocks.

```suggestion
        HTTP/3 availability must be manually advertised, preferably in each location block.
```
