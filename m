From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 22:18:17 +0000
Message-ID: <350751.rc1813789962@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.42fb6465a130@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.42fb6465a130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1813789962
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -19,9 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  pnpmWorkspaces = [ "bash-language-server" ];
>    pnpmDeps = pnpm_8.fetchDeps {
> -    inherit (finalAttrs) pname version src pnpmWorkspace;
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      pnpmWorkspace

Same for `astro-language-server`
```suggestion
      pnpmWorkspaces
```
