From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mercadopago: fix build
Date: Fri, 15 Nov 2024 10:51:51 +0000
Message-ID: <356138.rc1843585651@nixpkgs.nixlore.dev>
In-Reply-To: <356138.patch.9d271656f5b9@nixpkgs.nixlore.dev>
References: <356138@nixpkgs.nixlore.dev> <356138.patch.9d271656f5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356138#discussion_r1843585651
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mercadopago/default.nix b/pkgs/development/python-modules/mercadopago/default.nix
> @@ -20,18 +21,24 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ requests ];
> +  dependencies = [
> +    requests
> +  ];
> +
> +  build-system = [
> +    setuptools
> +  ];

```suggestion
  build-system = [
    setuptools
  ];
  
  dependencies = [
    requests
  ];
```
