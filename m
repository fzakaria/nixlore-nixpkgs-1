From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yarg: remove nose and modernize
Date: Sun, 14 Jul 2024 20:37:10 +0000
Message-ID: <327170.rc1677201336@nixpkgs.nixlore.dev>
In-Reply-To: <327170.rc1677199028@nixpkgs.nixlore.dev>
References: <327170@nixpkgs.nixlore.dev> <327170.rc1677199028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327170#discussion_r1677201336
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

I'll make one and submit a PR, and just add the commit patch here. If it's merged and a release is made, great! If not, the commit still exists, and the patch will work just fine.
