From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 02 Jan 2025 12:26:08 +0000
Message-ID: <367106.rc1900829544@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1897409042@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1897409042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1900829544
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -37,14 +45,36 @@ in
> [...]
> +      "pkgs"
> +      "jupyter"
> +    ] { };
> +
> +    extraPackages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];
> +      example = ''

Not sure why this would be necessary but it doesn't hurt I guess. Added
