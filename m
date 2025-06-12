From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Thu, 12 Jun 2025 01:07:10 +0000
Message-ID: <405037.rc2141332335@nixpkgs.nixlore.dev>
In-Reply-To: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2141332335
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-H7w2+yVsQPnvVD8Ro/Ibx5gECm/odF7ssV26JrXkN6w=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  preBuild = "python${python.pythonVersion} gensetup.py --pyproject.toml; rm -rf perftest;";

maybe this? (unsure)
```suggestion
  preBuild = "${python.interpreter} gensetup.py --pyproject.toml; rm -rf perftest;";
```
