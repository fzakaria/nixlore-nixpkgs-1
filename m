From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Mon, 07 Oct 2024 19:23:18 +0000
Message-ID: <346776.rc1790758033@nixpkgs.nixlore.dev>
In-Reply-To: <346776.rc1789134905@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.rc1789134905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1790758033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,6 +444,9 @@ let
>          proxy_set_header Upgrade $http_upgrade;
>          proxy_set_header Connection $connection_upgrade;
>        ''}
> +      ${optionalString (config.uwsgiPass != null)
> +        "uwsgi_pass ${config.uwsgiPass};"

I think it functions the same but I don't think we need that option at all. According to the nginx docs, the record is cached for it's TTL lifetime. If you want to refresh it more often, I would recommend to reduce the records TTL to a minumum or use a caching proxy like unbound and set an upper limit on TTL.

I am going to create a PR to remove the option.
