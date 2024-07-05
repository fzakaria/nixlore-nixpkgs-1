From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Fri, 05 Jul 2024 06:53:52 +0000
Message-ID: <323493.rc1666403611@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1665300400@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1665300400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1666403611
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -29,6 +31,9 @@
>              outputHash = "";
>              outputHashAlgo = "sha256";
>            };
> +      extraPnpmInstallFlags =
> +        if pnpmWorkspace != "" then "--filter=${pnpmWorkspace}"
> +        else "";

> this would also be nice as similar to above, this would also be nice as similar to above, callers would be able to use standard `mkDerivation` variables rather than unique ones found here

I agree that `installFlags` is a better variable name (pushed this change), but I'm not sure how that helps someone override this variable with an interface similar to `mkDerivation`...
