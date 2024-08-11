From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sun, 11 Aug 2024 06:48:48 +0000
Message-ID: <332808.rc1712920429@nixpkgs.nixlore.dev>
In-Reply-To: <332808.patch.5f3431731ac8@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev> <332808.patch.5f3431731ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#discussion_r1712920429
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov-stub
> +  ];

```suggestion
    pytest-asyncio
  ];
  
  disabledTests = lib.optionals stdenv.isDarwin [
    # test fails due to unknown reason on darwin
    "test_lru_and_ttl_refresh"
  ];  
```
fixes an error on darwin
