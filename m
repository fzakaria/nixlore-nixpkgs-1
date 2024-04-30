From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 06:03:50 +0000
Message-ID: <307833.rc1584176040@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1583944923@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1583944923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584176040
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postInstall = ''
> +    # Make python lib properly accessible
> +    target_dir=$out/${python3.sitePackages}
> +    mkdir -p $(dirname $target_dir)
> +    mv $out/python $target_dir
> +    # required for cmake to find the bindings, when included in other projects
> +    ln -s $target_dir $out/python

I'm open to either (first moving, then linking vs. the other way around) 👍
