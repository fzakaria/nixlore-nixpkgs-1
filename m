From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 04 Aug 2025 21:04:37 +0000
Message-ID: <423686.rc2252579213@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2252579213
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    pnpm build
> +    pnpm prune --prod
> +    # Clean up broken symlinks left behind by `pnpm prune`
> +    # https://github.com/pnpm/pnpm/issues/3645
> +    find node_modules -xtype l -delete

If you run the the build again with `--check` for the stable `nix-build` CLI or `--rebuild` for the newer `nix build` CLI, you can see that the two outputs differ. To find out why, you can run `diffoscope` with those outputs, and you'll see that PNPM puts there some timestamps and a random storeDir. These files are not needed for the package, we can remove them to make the build reproducible

```suggestion
    find node_modules -xtype l -delete
    # Remove non-deterministic files
    rm node_modules/.modules.yaml
    rm node_modules/.pnpm-workspace-state.json

```
