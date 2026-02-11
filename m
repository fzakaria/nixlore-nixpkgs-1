From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 11 Feb 2026 12:56:07 +0000
Message-ID: <376299.rc2793149144@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2793149144
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -8,78 +8,38 @@
> [...]
> +      bunWorkspaces
> +      ;
> +    hash = "sha256-iJDxgyG1RlDTUkt9EwCW3HC9qIc/G1yGgdOMti7oacs=";
> +
> +    postInstall = ''
> +      bun run ./nix/scripts/canonicalize-node-modules.ts
> +      bun run ./nix/scripts/normalize-bun-binaries.ts
>      '';

I think this is only required to mitigate hash inconsistencies. If you do similair stuff in your configHook then this might not be necessary.
