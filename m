From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Thu, 04 Jan 2024 06:14:40 +0000
Message-ID: <272895.rc1441377484@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1441377484
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    npmDepsHash = "sha256-NDjADRnJHOA2gbj7Ah5BQkFZPbqx2vZjarQeO4LBITI=";
> +
> +    sourceRoot = "${src.name}/website";
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      mv build/ $out/site

As far as I can tell, [upstream code](https://github.com/freifunkMUC/wg-access-server/blob/4e6007e66a904eba374879b0814ef313c1ac0741/internal/services/website_router.go#L20) looks for `website/build` relative to the current working directory.

Does this currently work? I think we need to
- Change the ui output to look like `.../website/path`
- Add a patch to modify the line I linked above to hardcode the ui output path
- Remove the part installing the site from postInstall
