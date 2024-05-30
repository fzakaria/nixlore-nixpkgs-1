From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sphinxawesome-theme: init at 5.1.4
Date: Thu, 30 May 2024 11:57:05 +0000
Message-ID: <314095.rc1620569855@nixpkgs.nixlore.dev>
In-Reply-To: <314095.rc1620560564@nixpkgs.nixlore.dev>
References: <314095@nixpkgs.nixlore.dev> <314095.rc1620560564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314095#discussion_r1620569855
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxawesome-theme/default.nix b/pkgs/development/python-modules/sphinxawesome-theme/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  poetry-core,
> +  sphinx,
> +  beautifulsoup4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxawesome_theme";

this cause a `404` from `fetchPypi`, so i did
```nix
  pname = "sphinxawesome-theme";
  version = "5.1.4";
  pyproject = true;

  src = fetchPypi {
    inherit version;
    pname = "sphinxawesome_theme";
    hash = "sha256-OwikuKJrPo4vNaud/9JToYYJePV6Kew8izYbr/qKTtQ=";
  };

```
