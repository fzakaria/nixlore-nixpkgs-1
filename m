From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:48:37 +0000
Message-ID: <307833.rc1583944923@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583944923
X-GitHub-Login: amarshall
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

Why are we moving everything from $out/python only to link back to it? Why not just link the other way?
