From: "bollu" <bollu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.0b3
Date: Tue, 19 Dec 2023 13:12:52 +0000
Message-ID: <275405.rc1431387231@nixpkgs.nixlore.dev>
In-Reply-To: <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
References: <275405@nixpkgs.nixlore.dev> <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275405#discussion_r1431387231
X-GitHub-Login: bollu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hotcrp.nix b/nixos/modules/services/web-apps/hotcrp.nix
> @@ -0,0 +1,205 @@
> [...]
> +
> +  # implementation
> +  config =
> +    let
> +      virtualHosts = filter (host: host != null) (mapAttrsToList (k: opts: opts.nginxVirtualHost) cfg.instances);
> +    in
> +      {
> +        assertions = [ { assertion = false; message = "assert(false)"; } ];

Why is this assertion never triggered? I would like to throw an error, but I don't know how.
