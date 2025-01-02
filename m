From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Thu, 02 Jan 2025 12:25:38 +0000
Message-ID: <367106.rc1900829212@nixpkgs.nixlore.dev>
In-Reply-To: <367106.rc1897389223@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.rc1897389223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1900829212
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -37,14 +45,36 @@ in
> [...]
> +          pkgs.python3.pkgs.nbconvert
> +          pkgs.python3.pkgs.playwright
> +        ]
> +      '';
> +      description = ''Extra packages to be available in the jupyter runtime enviroment'';
> +    };
> +    extraEnvironmentVariables = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.anything;

Added. Good idea
