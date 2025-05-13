From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 13 May 2025 21:13:16 +0000
Message-ID: <406847.rc2087642791@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.b0731caa940f@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.b0731caa940f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2087642791
X-GitHub-Login: ambroisie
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

Could we instead patch it so that it is set at runtime (e.g: through an environment/config variable)?

This would avoid needing to rebuild the package locally to set the redirect.
