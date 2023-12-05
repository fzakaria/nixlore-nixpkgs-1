From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safeeyes: use the installed share files
Date: Tue, 05 Dec 2023 16:59:41 +0000
Message-ID: <269445.rc1415994995@nixpkgs.nixlore.dev>
In-Reply-To: <269445.patch.2b52fc516d80@nixpkgs.nixlore.dev>
References: <269445@nixpkgs.nixlore.dev> <269445.patch.2b52fc516d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269445#discussion_r1415994995
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/safeeyes/default.nix b/pkgs/applications/misc/safeeyes/default.nix
> @@ -25,6 +25,10 @@ buildPythonApplication rec {
>      hash = "sha256-tvsBTf6+zKBzB5aL+LUcEvE4jmVHnnoY0L4xoKMJ0vM=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "sys.prefix" "'/'"

```suggestion
    substituteInPlace setup.py --replace "root_dir = sys.prefix" "root_dir = '/'"
```
