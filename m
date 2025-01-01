From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcsi: relax python deps, run tests
Date: Wed, 01 Jan 2025 23:20:12 +0000
Message-ID: <370054.rc1900476053@nixpkgs.nixlore.dev>
In-Reply-To: <370054.patch.cd90665c656a@nixpkgs.nixlore.dev>
References: <370054@nixpkgs.nixlore.dev> <370054.patch.cd90665c656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370054#discussion_r1900476053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcsi/package.nix b/pkgs/by-name/vc/vcsi/package.nix
> @@ -18,7 +18,10 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-I0o6GX/TNMfU+rQtSqReblRplXPynPF6m2zg0YokmtI=";
>    };
>  
> -  nativeBuildInputs = [ python3Packages.poetry-core ];
> +  nativeBuildInputs = [
> +    python3Packages.poetry-core
> +    python3Packages.pytestCheckHook

Into nativeCheckInputs instead.
