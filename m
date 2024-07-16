From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.humanize: 4.9.0 -> 4.10.0
Date: Tue, 16 Jul 2024 11:55:34 +0000
Message-ID: <325958.rc1679260630@nixpkgs.nixlore.dev>
In-Reply-To: <325958.patch.f32988a3bcf6@nixpkgs.nixlore.dev>
References: <325958@nixpkgs.nixlore.dev> <325958.patch.f32988a3bcf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325958#discussion_r1679260630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -35,12 +37,13 @@ buildPythonPackage rec {
> [...]
> -    cp -r 'src/humanize/locale' "$out/lib/"*'/site-packages/humanize/'
> +    cp -r 'src/humanize/locale' "$out/${python3.sitePackages}/humanize/"
>    '';
>  
>    nativeCheckInputs = [
>      freezegun
>      pytestCheckHook
> +    pytest-cov

```suggestion
```
collecting cov is pointless for us and only slows things down
