From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.imread: Fix testing
Date: Tue, 05 Mar 2024 04:47:36 +0000
Message-ID: <293391.rc1512128928@nixpkgs.nixlore.dev>
In-Reply-To: <293391.patch.2a67612019f5@nixpkgs.nixlore.dev>
References: <293391@nixpkgs.nixlore.dev> <293391.patch.2a67612019f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293391#discussion_r1512128928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imread/default.nix b/pkgs/development/python-modules/imread/default.nix
> @@ -22,9 +22,29 @@ buildPythonPackage rec {
> [...]
> +
> +  preCheck = ''
> +    cd $TMPDIR
> +    export HOME=$TMPDIR
> +    export OMP_NUM_THREADS=1
> +  '';
> +
> +

```suggestion
```
