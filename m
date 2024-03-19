From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdlauncher-carbon: init at 2.0.20
Date: Tue, 19 Mar 2024 04:43:02 +0000
Message-ID: <297096.rc1529698837@nixpkgs.nixlore.dev>
In-Reply-To: <297096.patch.19ddaceb6068@nixpkgs.nixlore.dev>
References: <297096@nixpkgs.nixlore.dev> <297096.patch.19ddaceb6068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297096#discussion_r1529698837
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  postConfigure =
> +    let
> +      libPath = lib.makeLibraryPath [
> +        libxcb
> +      ];
> +      binPath = lib.makeBinPath [
> +        xdg-utils
> +      ];

I'm not 100% sure this is needed, but I'm assuming that app does depend on xdg-utils to open up browser pages, including for signin. Would have to test on a system without it though.
