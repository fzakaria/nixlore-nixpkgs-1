From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yarg: remove nose and modernize
Date: Sun, 14 Jul 2024 21:02:55 +0000
Message-ID: <327170.rc1677204773@nixpkgs.nixlore.dev>
In-Reply-To: <327170.rc1677199028@nixpkgs.nixlore.dev>
References: <327170@nixpkgs.nixlore.dev> <327170.rc1677199028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327170#discussion_r1677204773
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarg/default.nix b/pkgs/development/python-modules/yarg/default.nix
> @@ -3,36 +3,41 @@
> [...]
> +    hash = "sha256-oAH1aED8i1Ew8CuiIjL4Oswo1p6CozohT9cRQLQAWMc=";
>    };
>  
> -  propagatedBuildInputs = [ requests ];
> +  patchPhase = ''
> +    substituteInPlace tests/test_package.py tests/test_release.py \
> +      --replace-fail "assertEquals" "assertEqual"
> +  '';

I've updated the package. It's now the latest commit of yarg(needed because it improves a few things and also lets my patch actually apply cleanly), and my patch is added, which allows tests to pass.
