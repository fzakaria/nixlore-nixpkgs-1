From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher: fix overriding umu-launcher-unwrapped arg
Date: Tue, 21 Jan 2025 23:34:05 +0000
Message-ID: <375588.rc1924493097@nixpkgs.nixlore.dev>
In-Reply-To: <375588.patch.b14e7f21b99a@nixpkgs.nixlore.dev>
References: <375588@nixpkgs.nixlore.dev> <375588.patch.b14e7f21b99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375588#discussion_r1924493097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -7,7 +7,8 @@ buildFHSEnv {
>    pname = "umu-launcher";
>    inherit (umu-launcher-unwrapped) version meta;
>  
> -  targetPkgs = pkgs: [ pkgs.umu-launcher-unwrapped ];
> +  # Use umu-launcher-unwrapped from the package args, to simplify overriding
> +  targetPkgs = pkgs: [ umu-launcher-unwrapped ];

Maybe we should replace pkgs with _ to make clear that it isn't being used?
