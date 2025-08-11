From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 20:13:52 +0000
Message-ID: <423686.rc2267921438@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252579213@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267921438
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

When I was making a comment above, I noticed this error. I'll check later why this file doesn't exist when trying to delete it, I'm pretty sure I previously tested it, maybe something changed on master?
```console
       > rm: cannot remove 'node_modules/.pnpm-workspace-state.json': No such file or directory
```
