From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Wed, 09 Oct 2024 15:26:20 +0000
Message-ID: <346776.rc1793731795@nixpkgs.nixlore.dev>
In-Reply-To: <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1793731795
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1163,6 +1173,14 @@ in
> [...]
> 
> +      {
> +        assertion = all (host: !(host.proxyPass && host.uwsgiPass != null)) (attrValues virtualHosts);
> +        message = ''
> +          Options services.nginx.service.virtualHosts.<name>.proxyPass and
> +          services.nginx.virtualHosts.<name>.uwsgiPass are mutually exclusive.
> +        '';
> +      }

This assertion is causing the eval failure. This should recurse through the locations of a virtual host instead because those options are part of locations.
