From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Wed, 25 Dec 2024 14:34:08 +0000
Message-ID: <367106.rc1897389223@nixpkgs.nixlore.dev>
In-Reply-To: <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1897389223
X-GitHub-Login: JohnRTitor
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

I think we should [inherit](https://github.com/NixOS/nixpkgs/blob/6c90912761c43e22b6fb000025ab96dd31c971ff/nixos/modules/config/shells-environment.nix#L41-L43) the `type` and `apply` from `environment.variables` like how `environment.sessionVariables` does.

https://github.com/NixOS/nixpkgs/blob/6c90912761c43e22b6fb000025ab96dd31c971ff/nixos/modules/config/system-environment.nix#L32
