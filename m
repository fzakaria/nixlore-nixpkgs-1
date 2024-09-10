From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.cython: adopt and rework
Date: Tue, 10 Sep 2024 22:27:02 +0000
Message-ID: <340579.rc1752855705@nixpkgs.nixlore.dev>
In-Reply-To: <340579.patch.d85ab646413b@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev> <340579.patch.d85ab646413b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579#discussion_r1752855705
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
> @@ -56,34 +38,87 @@ buildPythonPackage rec {
> [...]
> +          ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''
> +        ]
> +      );
> +    in
> +    ''
> +      runHook preCheck
> +      export HOME="$NIX_BUILD_TOP"
> +      ${python.interpreter} runtests.py # ${commandline}

```suggestion
      ${python.interpreter} runtests.py ${commandline}
```
