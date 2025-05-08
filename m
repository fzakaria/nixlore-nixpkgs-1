From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 08 May 2025 10:33:44 +0000
Message-ID: <396595.rc2079456041@nixpkgs.nixlore.dev>
In-Reply-To: <396595.patch.b9cccbb973f2@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.patch.b9cccbb973f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2079456041
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -123,7 +123,9 @@ let
>    #   allowUnfree = false;
>    #   allowUnfreePredicate = (x: pkgs.lib.hasPrefix "vscode" x.name);
>    # }
> -  allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
> +  allowUnfreePredicate =
> +    config.allowUnfreePredicate
> +      or (pkg: builtins.elem (lib.getName pkg) config.allowUnfreePackages or [ ]);

What happens when both `config.allowUnfreePackages` and `allowUnfreePredicate` are set? Is that something we'd like to assert against?
