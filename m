From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 19:37:44 +0000
Message-ID: <350751.rc1815605851@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815340666@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815340666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815605851
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -32,8 +32,14 @@
> [...]
>              outputHashAlgo = "sha256";
>            };
> -      installFlags = lib.optionalString (pnpmWorkspace != "") "--filter=${pnpmWorkspace}";
> +
> +      filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
>      in
> +    # pnpmWorkspace was deprecated, so throw if it's used.
> +    assert (lib.throwIf (args ? pnpmWorkspace)

> Can you give a more specific example? We've tried `args.pnpmWorkspace != null` but it caused this issue: [#350751 (comment)](https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1813860174)

I wasn't thinking of `args.pnpmWorkspace` v.s `args ? pnpmWorkspace`, but never mind, I thought it is weird how eventually you sort of `assert true`. I tried to demonstrate that something that looks better can be written, but I didn't succeed in that.
