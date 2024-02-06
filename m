From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 20:22:34 +0000
Message-ID: <286763.rc1480491392@nixpkgs.nixlore.dev>
In-Reply-To: <286763.patch.962cceda8eb1@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.patch.962cceda8eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480491392
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -71,7 +74,10 @@ buildPythonPackage rec {
>      zlib
>    ];
>  
> -  propagatedBuildInputs = [ filelock ];
> +  propagatedBuildInputs = [
> +    filelock
> +    setuptools

Please add a comment, ideally with a permalink. Otherwise the next editor's first prompt might be to remove this as it looks like a mistake
