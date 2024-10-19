From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 01:34:52 +0000
Message-ID: <349472.rc1807139451@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.1f8a363d2966@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.1f8a363d2966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807139451
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchbench/default.nix b/pkgs/development/python-modules/torchbench/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pytorch";
> +    repo = "benchmark";
> +    rev = "00c9b9ed61b70425e6875e0c4d6c5ad18a1b1d4c";
> +    hash = "sha256-Sc50BvIQWVZgotOOC1sG3qjVHRbqxDcLH4xA+Vt/T3o=";
> +    fetchSubmodules = true;
> +  };
> +

```suggestion
  postPatch = ''
    substituteInPlace torchbenchmark/__init__.py \
      --replace-fail "REPO_PATH = Path(os.path.abspath(__file__)).parent.parent" "REPO_PATH = Path('$src')"
  '';
```
A relative path outside the package called `REPO_PATH` is used in many places. We could replace all REPO_PATHs in this way.
I'm not sure that's the best approach.

https://github.com/search?q=repo%3Apytorch%2Fbenchmark%20REPO_PATH&type=code
