From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Fri, 16 Aug 2024 13:36:41 +0000
Message-ID: <334984.rc1719854897@nixpkgs.nixlore.dev>
In-Reply-To: <334984.patch.526197eff987@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.patch.526197eff987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1719854897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postInstall =
> +    let
> +      py3-ws = python3.withPackages (ps: with ps; [ websockets ]);
> +    in
> +    ''
> +      cd ../plugin
> +      PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py

Can't we put this into nativeBuildInputs instead?
