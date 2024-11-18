From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 18 Nov 2024 12:50:45 +0000
Message-ID: <354823.rc1846530934@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1846530934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "arxiv.py";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-2+Wyu4nQip9NDdJ1jHLRPcn21gpGFEfVz3zDruYZpeo=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [

```suggestion
  build-system = [ setuptools ];

  pythonRelaxDeps = [
    "feedparser"
    "requests"
  ];

  dependencies = [
```
