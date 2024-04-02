From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Tue, 02 Apr 2024 17:37:21 +0000
Message-ID: <299626.rc1548300681@nixpkgs.nixlore.dev>
In-Reply-To: <299626.rc1546796251@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev> <299626.rc1546796251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#discussion_r1548300681
X-GitHub-Login: stv0g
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

Thanks :) I removed it in c12cd7ea273caf8fe9a3daefe7e5babf27d18e9f
