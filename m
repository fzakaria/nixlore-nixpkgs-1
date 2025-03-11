From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 10:10:45 +0000
Message-ID: <388941.rc1988881634@nixpkgs.nixlore.dev>
In-Reply-To: <388941.patch.e8483e5d2f04@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev> <388941.patch.e8483e5d2f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#discussion_r1988881634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -21,19 +26,34 @@ buildPythonPackage rec {
> [...]
> +    scikit-build-core
> +    setuptools
> +  ];
> +  dontUseCmakeConfigure = true;
> +  dependencies = [ numpy ];
>  
> -  nativeCheckInputs = [
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```

python test dependencies should indeed be in `nativeCheckInputs`.
