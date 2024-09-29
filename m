From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 16:57:35 +0000
Message-ID: <345325.rc1780087690@nixpkgs.nixlore.dev>
In-Reply-To: <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1780087690
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  wrapperScript = writeShellScriptBin "usc-game-wrapped" ''
> +    DATA_PATH=$HOME/.config/usc
> +    mkdir -p $DATA_PATH
> +
> +    cp -r @out@/bin/audio $DATA_PATH
> +    cp -r @out@/bin/fonts $DATA_PATH
> +    cp -r @out@/bin/skins $DATA_PATH
> +    cp -r @out@/bin/LightPlugins $DATA_PATH

Does the game really require copying all of this into the data path every time? And if so, it probably should go into `XDG_DATA_HOME` or `XDG_STATE_HOME` instead
