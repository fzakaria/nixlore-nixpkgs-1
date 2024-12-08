From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 08 Dec 2024 01:49:07 +0000
Message-ID: <310138.rc1874595356@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.7a7d1288181b@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.7a7d1288181b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1874595356
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -16,6 +16,7 @@ let
>  
>    cfg = config.services.monado;
>  
> +  package = cfg.package.override { withUltraleap = cfg.enableUltraleap; };

It could be better to use `apply` on the package option itself rather than override it in in a local scope like this -- as the former would allow users to inspect the package actually being used
