From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Mon, 07 Jul 2025 23:08:48 +0000
Message-ID: <423177.rc2191158219@nixpkgs.nixlore.dev>
In-Reply-To: <423177.rc2190610134@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.rc2190610134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2191158219
X-GitHub-Login: yzhou216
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

Done
