From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.textual: 1.0.0 -> 2.1.2
Date: Thu, 13 Mar 2025 16:03:12 +0000
Message-ID: <382551.rc1993849808@nixpkgs.nixlore.dev>
In-Reply-To: <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev> <382551.patch.81ce54444e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551#discussion_r1993849808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-textual-snapshot/default.nix b/pkgs/development/python-modules/pytest-textual-snapshot/default.nix
> @@ -45,11 +57,16 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pytest_textual_snapshot" ];
>  
> -  meta = with lib; {
> +  postInstall = ''
> +    mkdir $out/share/
> +    cp -r resources $out/share/

```suggestion
    mkdir $out/share/pytest-textual-snapshot/
    cp -r resources $out/share/pytest-textual-snapshot/
```
