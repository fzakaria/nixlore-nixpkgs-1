From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] theia-ide: init at 1.63.200
Date: Mon, 30 Jun 2025 20:20:09 +0000
Message-ID: <421273.rc2175825025@nixpkgs.nixlore.dev>
In-Reply-To: <421273.rc2175693603@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev> <421273.rc2175693603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273#discussion_r2175825025
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
> @@ -0,0 +1,305 @@
> [...]
> +    xorg.libXcomposite
> +    xorg.libXdamage
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXrandr
> +    libgbm
> +    expat
> +    xorg.libxcb  # DONE ABOVE

tried this, and it seems to work well :smiley::+1: 

also, it seems to have made the build command (both of `nix-build -A theia` and `nix build`) extremely fast, like it's using cache from previous runs or something.  earlier, it used to _always_ build.  

is it causal or just coincidence?  what can be the reason for this?

----
P.S: just for my own curiousity, no, `libxslt`, `libxkbcommon` do _not_ belong to `xorg`
