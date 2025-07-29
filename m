From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Tue, 29 Jul 2025 11:55:50 +0000
Message-ID: <402103.rc2239563515@nixpkgs.nixlore.dev>
In-Reply-To: <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev> <402103.patch.34f8d0118fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#discussion_r2239563515
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "--enable-malloc0returnsnull"
> +    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "ac_cv_path_RAWCPP=cpp";
> +
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { CPP = "clang -E -"; };
> +
> +  postInstall = ''
> +    # Remove useless DocBook XML files.
> +    test -d $out/share/doc # fail if $out/share/doc doesn't exist

Could we avoid this by dropping `-f` from rm?
