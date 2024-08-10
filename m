From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 08:11:10 +0000
Message-ID: <332808.rc1712601068@nixpkgs.nixlore.dev>
In-Reply-To: <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.patch.e7c47c701bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712601068
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  doCheck = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sonic182";
> +    repo = "aiosonic";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-RMkmmXUqzt9Nsx8N+f9Xdbgjt1nd5NuJHs9dzarx8IY=";
> +  };

```suggestion
  };
  
    postPatch = ''
      substituteInPlace pytest.ini --replace-fail \
        "addopts = --black --cov=aiosonic --cov-report term --cov-report html --doctest-modules" \
        "addopts = --doctest-modules"
  '';
```
this is needed, because we don't need to run coverage or `black`
