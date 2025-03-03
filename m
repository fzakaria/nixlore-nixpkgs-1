From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 03 Mar 2025 18:00:07 +0000
Message-ID: <384857.rc1977946248@nixpkgs.nixlore.dev>
In-Reply-To: <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1977946248
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      - For `nix fmt` to format all Nix files, add this to the `flake.nix` outputs:
> +
> +        ```nix
> +        formatter.''${system} = nixpkgs.legacyPackages.''${system}.nixfmt-tree;
> +        ```
> +
> +      - The same can be done more efficiently with the `treefmt` command,
> +        which you can get in `nix-shell`/`nix develop` by extending `mkShell` using

Why is using `treefmt` in a shell more efficient than using `nix fmt`?

Is this just because you don't need to use flakes and therefore don't need to copy the repo to the store before eval, or is there more to it?

Maybe a full explanation isn't needed in the long description, but mentioning efficiency without an explanation peaked my curiosity 😅
