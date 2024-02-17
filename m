From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Sat, 17 Feb 2024 12:55:55 +0000
Message-ID: <286763.rc1493332485@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1493330271@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1493330271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1493332485
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -71,7 +77,12 @@ buildPythonPackage rec {
>      zlib
>    ];
>  
> -  propagatedBuildInputs = [ filelock ];
> +  propagatedBuildInputs = [
> +    filelock
> +    # openai-triton uses setuptools at runtime:
> +    # https://github.com/NixOS/nixpkgs/pull/286763/files#r1480392652

(Could probably patch this to make setuptools optional/import it lazily in the fallback branch)
