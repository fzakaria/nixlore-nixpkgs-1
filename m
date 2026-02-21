From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Sat, 21 Feb 2026 15:27:46 +0000
Message-ID: <264799.rc2836279822@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r2836279822
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make HOME=$(pwd) DISTRIB=nixos V=1 DESTDIR=$out install
> +    runHook postInstall
> +  '';

We should be able to replace this with `makeFlags`/`makeFlagsArray`

https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-makeFlags
