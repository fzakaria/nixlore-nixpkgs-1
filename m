From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yarg: remove nose and modernize
Date: Sun, 14 Jul 2024 20:19:41 +0000
Message-ID: <327170.rc1677199028@nixpkgs.nixlore.dev>
In-Reply-To: <327170.patch.348834b510e3@nixpkgs.nixlore.dev>
References: <327170@nixpkgs.nixlore.dev> <327170.patch.348834b510e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327170#discussion_r1677199028
X-GitHub-Login: emilazy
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

I know this package has been mostly dormant for years, but it looks like there was a PR merged as recently as two years ago – do you think you’d be up for sending this patch and one to remove the nose dependencies upstream so the rest of the ecosystem can benefit? Still better to have this than not if that seems like too much fuss for a package that’s basically unmaintained anyway though!
