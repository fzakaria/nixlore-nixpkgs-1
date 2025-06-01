From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 09:31:30 +0000
Message-ID: <412863.rc2118940818@nixpkgs.nixlore.dev>
In-Reply-To: <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2118940818
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
> +
> +  meta = with lib; {
> +    description = "A fast type checker and IDE for Python";
> +    homepage = "https://github.com/facebook/pyrefly";
> +    license = licenses.mit;
> +    mainProgram = pname;

The mainProgram is not guaranteed to always be the same as the package name, and it's better to spell it out explicitly
```suggestion
    mainProgram = "pyrefly";
```
