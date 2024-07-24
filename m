From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Wed, 24 Jul 2024 08:26:04 +0000
Message-ID: <311156.rc1689359561@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1600090676@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1600090676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1689359561
X-GitHub-Login: 7c6f434c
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

Do you fix then later remove the same file in the current version?
