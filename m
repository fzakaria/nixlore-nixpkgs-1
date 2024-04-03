From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Wed, 03 Apr 2024 17:55:21 +0000
Message-ID: <299626.rc1550215647@nixpkgs.nixlore.dev>
In-Reply-To: <299626.rc1550152005@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev> <299626.rc1550152005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#discussion_r1550215647
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-openssl/package.nix b/pkgs/by-name/tp/tpm2-openssl/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      tpm2-tss
> +    ];
> +
> +    preConfigurePhases = [ "setConfigureFlags" ];
> +
> +    env.setConfigureFlags = ''
> +      export configureFlags="$configureFlags --with-modulesdir=$out/lib/ossl-modules"
> +    '';

Oh sorry, I am still a newbie in that regard :D

Fixed in https://github.com/NixOS/nixpkgs/commit/0321a11faeffe51312ba34d8d93b436c59d570ca
