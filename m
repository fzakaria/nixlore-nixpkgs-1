From: "naufik" <naufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Mon, 11 Nov 2024 07:40:49 +0000
Message-ID: <335519.rc1836077621@nixpkgs.nixlore.dev>
In-Reply-To: <335519.rc1829042332@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.rc1829042332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1836077621
X-GitHub-Login: naufik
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

@natsukium thanks for your guidance. Just stuck on this one as of today: tests seem to be failing without `requests-mock`... even when i tried loading into `optional-dependencies` (I got the list of test dependencies from [here](https://github.com/marqo-ai/py-marqo/blob/mainline/requirements.txt) and the optional-dependencies pattern sampling from a few other packages)

I've stripped down this list to as minimal as I can get it to build. What's the suggested/standard course of action here: should I just disable tests that can't run without requests-mock?

Thanks for your guidance in advance
