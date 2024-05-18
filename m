From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Sat, 18 May 2024 10:55:21 +0000
Message-ID: <311759.rc1605759417@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1601107792@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1601107792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1605759417
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "benmoran56";
> +    repo = "esper";
> +    rev = "v${version}";
> +    hash = "sha256-oH3POxrQPge9BZHG5Y/n9/sWjiCA19mqpoCZfPM6BzA=";
> +  };
> +
> +  build-system = [flit-core];
> +  doCheck = false;

> Upstream repo contains [tests](https://github.com/benmoran56/esper/tree/v3.2/tests).

Looks like that `pytestCheckHook` will work.

```nix
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
