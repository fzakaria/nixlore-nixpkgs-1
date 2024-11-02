From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pygmt: fix build by replacing invalid call to `env.get`
Date: Sat, 02 Nov 2024 04:36:16 +0000
Message-ID: <352875.rc1826477742@nixpkgs.nixlore.dev>
In-Reply-To: <352875.patch.982263611910@nixpkgs.nixlore.dev>
References: <352875@nixpkgs.nixlore.dev> <352875.patch.982263611910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352875#discussion_r1826477742
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
> @@ -33,7 +32,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pygmt/clib/loading.py \
> -      --replace "env.get(\"GMT_LIBRARY_PATH\", \"\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"
> +      --replace "env.get(\"GMT_LIBRARY_PATH\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"

```suggestion
      --replace-fail "env.get(\"GMT_LIBRARY_PATH\")" "env.get(\"GMT_LIBRARY_PATH\", \"${gmt}/lib\")"
```
