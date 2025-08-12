From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Tue, 12 Aug 2025 22:59:11 +0000
Message-ID: <423686.rc2271509921@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2268018443@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2268018443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2271509921
X-GitHub-Login: humemm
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

Thanks — I’ve removed the rm node_modules/.pnpm-workspace-state.json line from my branch since the file isn’t created anymore after 4ff4f8b on master. My branch now builds fine without it.
