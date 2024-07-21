From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 16:09:52 +0000
Message-ID: <274052.rc1685770632@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2190360539@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2190360539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685770632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    yarnLock = src + "/yarn.lock";
> +    packageJSON = ./package.json;
> +
> +    #prebuild phase
> +    preBuild = ''
> +      # copy built modules to package...
> +      echo "Copying built matrix-sdk-crypto-nodejs modules to package..."
> +      cp -a ${matrix-sdk-crypto-nodejs}/lib/node_modules/* node_modules/

This could probably just be a symlink.
