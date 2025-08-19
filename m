From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Tue, 19 Aug 2025 11:37:59 +0000
Message-ID: <423177.rc2284973175@nixpkgs.nixlore.dev>
In-Reply-To: <423177.rc2190610134@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.rc2190610134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2284973175
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
> +      --prefix PYTHONPATH : "${finalAttrs.pythonEnv}/lib/python${finalAttrs.pythonEnv.pythonVersion}/site-packages" \
> +      --prefix PATH : "${finalAttrs.pythonEnv}/bin"
> +
> +    runHook postInstall
> +  '';
> +
> +  pythonEnv = python3.withPackages (

Actually, for `finalAttrs` specifically, it might be best to define custom attrs, especially since they eventually won't be added to the build environment at all, unless referenced in another attribute or if they're in `env`.

But I won't force @yzhou216 to go back and forth on this.
