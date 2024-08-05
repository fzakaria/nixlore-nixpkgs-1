From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drumkv1: 0.9.23 -> 1.0.0 (+fix LV2 Qt UI issues)
Date: Mon, 05 Aug 2024 16:41:04 +0000
Message-ID: <326887.rc1704385122@nixpkgs.nixlore.dev>
In-Reply-To: <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
References: <326887@nixpkgs.nixlore.dev> <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326887#discussion_r1704385122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumkv1/default.nix b/pkgs/applications/audio/drumkv1/default.nix
> @@ -1,17 +1,52 @@
> [...]
> +
> +  installPhase = let
> +  lv2Dir = "$out/lib/lv2/drumkv1.lv2";
> +  in ''
> +    runHook preInstall
> +    make install
> +    mkdir -p ${lv2Dir}
> +    # -- some workaround, since it always wants to install to /$out/$out -- #

That means the install location in the cmake file is wrong. Please fix that. It likely needs FULL_INSTALL_DIR or so instead. This should also be upstreamed
