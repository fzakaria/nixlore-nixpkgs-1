From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 21:06:57 +0000
Message-ID: <423686.rc2268018443@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2268018443
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    pnpm build
> +    pnpm prune --prod
> +    # Clean up broken symlinks left behind by `pnpm prune`
> +    # https://github.com/pnpm/pnpm/issues/3645
> +    find node_modules -xtype l -delete
> +     # Remove non-deterministic files
> +    rm node_modules/.modules.yaml
> +    rm node_modules/.pnpm-workspace-state.json

The commit 4ff4f8b97c13345a1815c78d541bf5caa1b3ed0a (which is not on your branch, but on master) causes this file to not be created in the first place and a build failure. Please rebase to master and remove it:

```suggestion
```
