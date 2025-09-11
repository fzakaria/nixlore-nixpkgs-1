From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 11 Sep 2025 18:55:04 +0000
Message-ID: <396595.rc2342066248@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2079456041@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2079456041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2342066248
X-GitHub-Login: yuyuyureka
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

Since the option names ("allow[...]") suggest that _allowing_ a package via one of the options would allow it in general, I suggest using an "or" to combine them.
