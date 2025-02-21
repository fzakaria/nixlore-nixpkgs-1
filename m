From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mypy-boto3-builder: 8.8.0 -> 8.9.2
Date: Fri, 21 Feb 2025 10:39:32 +0000
Message-ID: <383883.rc1965262326@nixpkgs.nixlore.dev>
In-Reply-To: <383883.patch.e1bf200e1644@nixpkgs.nixlore.dev>
References: <383883@nixpkgs.nixlore.dev> <383883.patch.e1bf200e1644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383883#discussion_r1965262326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3-builder/default.nix b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
> @@ -33,32 +35,35 @@ buildPythonPackage rec {
> [...]
> -    hash = "sha256-aDQ+zznHS0EyanmasT1wOtw0jgo6SYGlR6132XXmqTc=";
> +    hash = "sha256-5BWwCEf1kz3l04b+nkPlX6fMUxTdBVyj7pYlAHqD02o=";
>    };
>  
> -  build-system = [ poetry-core ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "8.9.1"' 'version = "8.9.2"'

```suggestion
      --replace-fail 'version = "8.9.1"' 'version = "${version}"'
```
