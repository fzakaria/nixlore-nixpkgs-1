From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 18:55:49 +0000
Message-ID: <423686.rc2267707179@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252579213@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267707179
X-GitHub-Login: humemm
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

Good catch — thanks for pointing this out. I hadn’t run --check on this build, but you’re right that .modules.yaml and .pnpm-workspace-state.json contain non-deterministic data we don’t need. Removing them to make the build reproducible makes sense. I’ll incorporate this.
