From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:55:49 +0000
Message-ID: <311156.rc1600090676@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.0e17d6807174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600090676
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -1,30 +1,34 @@
> [...]
>    doCheck = false;
>  
>    postPatch = ''
>      sed -i -e "/argparse/d" setup.py
> +    substituteInPlace setup.py --replace-fail \
> +    "tests_require=['nose', 'pep8']" "tests_require=['pynose', 'pep8']"
> +    substituteInPlace test_pep8.py --replace-fail \
> +    'print message' 'print(message)'

```suggestion
    rm test_pep8.py
```
We test to make sure it works, so there is no need to check if the code follows pep8.
