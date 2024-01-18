From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: raise ulimit on darwin
Date: Thu, 18 Jan 2024 04:11:34 +0000
Message-ID: <281232.rc1456849001@nixpkgs.nixlore.dev>
In-Reply-To: <281232.patch.68ffb337b00f@nixpkgs.nixlore.dev>
References: <281232@nixpkgs.nixlore.dev> <281232.patch.68ffb337b00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281232#discussion_r1456849001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -140,6 +141,9 @@ buildPythonPackage rec {
>    preCheck = ''
>      export HOME=$TMPDIR
>      cat ${./conftest-skip-network-errors.py} >> test/conftest.py
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # OSError: [Errno 24] Too many open files
> +    ulimit -n 4096

```suggestion
    ulimit -n 1024
```
nit: use same number as linux default.
