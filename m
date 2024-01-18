From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixops_plugged: attrset of nixops builds, with varying plugin sets included
Date: Thu, 18 Jan 2024 23:05:22 +0000
Message-ID: <281883.rc1458066902@nixpkgs.nixlore.dev>
In-Reply-To: <281883.rc1458047361@nixpkgs.nixlore.dev>
References: <281883@nixpkgs.nixlore.dev> <281883.rc1458047361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281883#discussion_r1458066902
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
> @@ -43,14 +43,26 @@ let
> [...]
> +in lib.mapAttrs
> +  (name: plugnames: withPlugins (ps: map (k: builtins.getAttr k ps) plugnames) )
> +  {
> +    minimal      = [];
> +    aws          = [ "nixops-aws" ];
> +    digitalocean = [ "nixops-digitalocean" ];
> +    gce          = [ "nixops-gce" ];
> +    hercules-ci  = [ "nixops-hercules-ci" ];

Note that it's still fully available in `nixops_unstable`, via `nixops_plugged.full`.
