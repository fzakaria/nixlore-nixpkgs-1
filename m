From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 11 Jan 2024 21:52:56 +0000
Message-ID: <280062.rc1449440294@nixpkgs.nixlore.dev>
In-Reply-To: <280062.patch.0b896418c3bb@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.patch.0b896418c3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1449440294
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/package.nix b/pkgs/by-name/pr/proj-data/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    for grid in ${builtins.toString gridPackages}; do
> +      if [ ! -d $grid ]; then
> +        echo "ERROR: Grid ($grid) does not exist."
> +        exit 1
> +      fi
> +
> +      cp $grid/!(*.sh|*.py) $out/

```suggestion
      cp "$grid"/!(*.sh|*.py) "$out"/
```

That said, would it be possible to create a positive rather than negative glob to include the relevant files? Something like `*.json *.tif *.tiff *.txt`?
