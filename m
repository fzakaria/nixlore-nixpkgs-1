From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 16 Jan 2025 07:40:30 +0000
Message-ID: <367106.rc1917887314@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1915786611@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1915786611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1917887314
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -2,29 +2,38 @@
> [...]
> -  package = cfg.package;
> +  package = pkgs.python3.withPackages (
> +    ps:
> +    [
> +      cfg.package
> +    ]
> +    ++ cfg.extraPackages
> +  );

Can you add this to the release notes?
