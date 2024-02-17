From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Sat, 17 Feb 2024 12:41:49 +0000
Message-ID: <286763.rc1493330776@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1493330271@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1493330271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1493330776
X-GitHub-Login: CertainLach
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

I guess, 
`https://github.com/NixOS/nixpkgs/pull/286763/#discussion_r1480392652`
would be a better link?

I have no idea how those references work
