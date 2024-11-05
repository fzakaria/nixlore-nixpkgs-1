From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Tue, 05 Nov 2024 09:46:02 +0000
Message-ID: <335519.rc1829042332@nixpkgs.nixlore.dev>
In-Reply-To: <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1829042332
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "tests/v2_tests/test_get_indexes.py"
> +    "tests/v2_tests/test_hybrid_search.py"
> +    "tests/v2_tests/test_logging.py"
> +    "tests/v2_tests/test_recommend.py"
> +  ];
> +
> +  dependencies =
> +    [ requests packaging pip setuptools urllib3 pydantic requests-mock ];

```suggestion
  dependencies = [
    packaging
    pydantic
    requests
    typing-extensions
    urllib3
  ];
```
Please respect `install_requires`.
https://github.com/marqo-ai/py-marqo/blob/fbf4d7b54f9e20917a6f37a17a54755b20657965/setup.py#L8-L15
