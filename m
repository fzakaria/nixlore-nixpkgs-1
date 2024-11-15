From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mopidy: test & cleanup
Date: Fri, 15 Nov 2024 16:31:38 +0000
Message-ID: <356021.rc1844143285@nixpkgs.nixlore.dev>
In-Reply-To: <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev> <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021#discussion_r1844143285
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -1,23 +1,19 @@
> [...]
> +  mopidyConf = pkgs.writeText "mopidy.conf" cfg.configuration;
>  
> -  mopidyEnv = buildEnv {
> -    name = "mopidy-with-extensions-${mopidy.version}";
> -    paths = closePropagation cfg.extensionPackages;
> -    pathsToLink = [ "/${mopidyPackages.python.sitePackages}" ];
> -    nativeBuildInputs = [ makeWrapper ];
> +  mopidyEnv = pkgs.buildEnv {

It's necessary to add `ignoreCollisions = true;` here to fix cross-compiling when using extension packages, see  #354069. That will fix #297539.
