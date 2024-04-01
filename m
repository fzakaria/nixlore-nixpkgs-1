From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Mon, 01 Apr 2024 20:09:10 +0000
Message-ID: <299626.rc1546796251@nixpkgs.nixlore.dev>
In-Reply-To: <299626.patch.c29744a0fe39@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev> <299626.patch.c29744a0fe39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#discussion_r1546796251
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-openssl/package.nix b/pkgs/by-name/tp/tpm2-openssl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    export configureFlags="$configureFlags --with-modulesdir=$out/lib/ossl-modules"
> +  '';
> +
> +  prePatch = ''
> +    echo ${finalAttrs.version} > VERSION
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

I see @r-ryantm updating packages that don't have this. I mostly see this `gitUpdater` used for packages with self-hosted git repositories. Is this needed, or can it be removed?
