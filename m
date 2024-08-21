From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Wed, 21 Aug 2024 18:25:58 +0000
Message-ID: <334984.rc1725532214@nixpkgs.nixlore.dev>
In-Reply-To: <334984.rc1719854897@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.rc1719854897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1725532214
X-GitHub-Login: Sicheng-Pan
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

I think that's a separate issue that should probably be addressed in another PR. I also notice similar workaround in other packages as well, so I think this might be fine for now.
