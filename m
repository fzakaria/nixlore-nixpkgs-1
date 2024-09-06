From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rising: patch for python 3.12
Date: Fri, 06 Sep 2024 19:38:45 +0000
Message-ID: <339178.rc1747630912@nixpkgs.nixlore.dev>
In-Reply-To: <339178.patch.b59af8aadf76@nixpkgs.nixlore.dev>
References: <339178@nixpkgs.nixlore.dev> <339178.patch.b59af8aadf76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339178#discussion_r1747630912
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rising/default.nix b/pkgs/development/python-modules/rising/default.nix
> @@ -33,6 +34,14 @@ buildPythonPackage rec {
>  
>    pythonRelaxDeps = [ "lightning-utilities" ];
>  
> +  # Remove vendorized versioneer (incompatible with python 3.12)
> +  postPatch = ''
> +    substituteInPlace versioneer.py \
> +      rm versioneer.py

```suggestion
    rm versioneer.py
```
