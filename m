From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mopidy: test & cleanup
Date: Fri, 15 Nov 2024 16:43:56 +0000
Message-ID: <356021.rc1844161614@nixpkgs.nixlore.dev>
In-Reply-To: <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev> <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021#discussion_r1844161614
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -1,23 +1,19 @@
> [...]
> -    name = "mopidy-with-extensions-${mopidy.version}";
> -    paths = closePropagation cfg.extensionPackages;
> -    pathsToLink = [ "/${mopidyPackages.python.sitePackages}" ];
> -    nativeBuildInputs = [ makeWrapper ];
> +  mopidyEnv = pkgs.buildEnv {
> +    name = "mopidy-with-extensions-${cfg.package.version}";
> +    paths = lib.closePropagation cfg.extensionPackages;
> +    pathsToLink = [ "/${pkgs.mopidyPackages.python.sitePackages}" ];

I'm concerned that this might allow mixing the extension packages and the `mopidy` package in an unsafe way.

For instance, assume that this service is being used from a stable branch of NixOS.
If someone sets the `package` option to use the `unstable` Mopidy package, what happens when the branches target different versions of Python?
Which version of Python will be used, the one from stable or unstable? Or perhaps it will use some combination of versions?
