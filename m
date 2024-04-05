From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: re-add tetrio-plus, now from source
Date: Fri, 05 Apr 2024 23:00:56 +0000
Message-ID: <301169.rc1554401574@nixpkgs.nixlore.dev>
In-Reply-To: <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
References: <301169@nixpkgs.nixlore.dev> <301169.patch.3e9e7d092f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301169#discussion_r1554401574
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
> @@ -0,0 +1,155 @@
> [...]
> +    patchShebangs node_modules/
> +
> +    cd ..
> +
> +    # The simple build script expects the vanilla asar located here
> +    # This patches the vanilla code to load the tetrio-plus code
> +    ln -s ${tetrio-src}/opt/TETR.IO/resources/app.asar app.asar
> +    node ./scripts/build-electron.js

Maybe we should reimplement this script on our side, since it does some things for say uninstalling that we can't do in the nix package anyway.
