From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jxlpy: init at 0.9.5
Date: Wed, 21 Aug 2024 23:46:00 +0000
Message-ID: <334948.rc1725968514@nixpkgs.nixlore.dev>
In-Reply-To: <334948.patch.82c09b6d343e@nixpkgs.nixlore.dev>
References: <334948@nixpkgs.nixlore.dev> <334948.patch.82c09b6d343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334948#discussion_r1725968514
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jxlpy/default.nix b/pkgs/development/python-modules/jxlpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    setuptools
> +    cython
> +  ];
> +
> +  buildInputs = [ libjxl ];
> +
> +  pythonImportsCheck = [ "jxlpy" ];
> +

```suggestion
  # no tests
  doCheck = false;
```
We highly recommend enabling tests, so if there are no tests, could you explicitly disable them?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
