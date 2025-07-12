From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.laspy: Add fast lazrs backend
Date: Sat, 12 Jul 2025 14:42:09 +0000
Message-ID: <423671.rc2202706869@nixpkgs.nixlore.dev>
In-Reply-To: <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
References: <423671@nixpkgs.nixlore.dev> <423671.patch.780b0fcd9a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423671#discussion_r2202706869
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lazrs/default.nix b/pkgs/development/python-modules/lazrs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}";

```suggestion
    inherit pname version src;
```
