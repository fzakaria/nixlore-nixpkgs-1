From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 14 May 2025 18:08:00 +0000
Message-ID: <406847.rc2089481818@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2087642791@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2087642791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2089481818
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -8,10 +8,17 @@
> [...]
>    extraBuildEnv ? { },
> +  # This package contains serveral sub-applications. This specifies which of them you want to build.
> +  enteApp ? "photos",
> +  # Accessing some apps (such as account) directly will result in a hardcoded redirect to ente.io.
> +  # To prevent users from accidentally logging in to ente.io instead of the selfhosted instance, you
> +  # can set this parameter to override these occurrences with your own url. Must include the schema.
> +  # Example: https://my-ente.example.com
> +  enteMainUrl ? null,

And I think it would be difficult to replace anyway. The default `ente.io` occurs multiple times in the codebase, so to replace it after compilation and minification you would need to know which one should be there and which one to replace. Or you could replace it before compilation by some kind of placeholder, but that would break the package for anyone not using the nixos module.
