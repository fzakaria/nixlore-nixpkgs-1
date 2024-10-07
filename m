From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: expand proxyResolveWhileRunning's description
Date: Mon, 07 Oct 2024 21:29:59 +0000
Message-ID: <347164.rc1790900198@nixpkgs.nixlore.dev>
In-Reply-To: <347164.patch.a155c718d3a2@nixpkgs.nixlore.dev>
References: <347164@nixpkgs.nixlore.dev> <347164.patch.a155c718d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347164#discussion_r1790900198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1163,6 +1153,14 @@ in
> [...]
> 
> +      {
> +        assertion = all (host: !(host.proxyPass && host.uwsgiPass != null)) (attrValues virtualHosts);
> +        message = ''
> +          Options services.nginx.service.virtualHosts.<name>.proxyPass and
> +          services.nginx.virtualHosts.<name>.uwsgiPass are mutually exclusive.
> +        '';
> +      }

Wrong PR?
