From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 22:42:59 +0000
Message-ID: <350751.rc1813860174@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.698f4accb3a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1813860174
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -32,79 +33,84 @@
> [...]
>            };
> -      installFlags = lib.optionalString (pnpmWorkspace != "") "--filter=${pnpmWorkspace}";
> +
> +      filterFlags = lib.map (package: "--filter=${package}") pnpmWorkspaces;
>      in
> -    stdenvNoCC.mkDerivation (
> -      finalAttrs:
> +    lib.throwIf (args.pnpmWorkspace != null)

This was the other eval error: `error: attribute 'pnpmWorkspace' missing`
```suggestion
    lib.throwIf (builtins.hasAttr "pnpmWorkspace" args)
```
