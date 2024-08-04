From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy-groupies: init at 0.11.2
Date: Sun, 04 Aug 2024 05:03:46 +0000
Message-ID: <332158.rc1703046549@nixpkgs.nixlore.dev>
In-Reply-To: <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
References: <332158@nixpkgs.nixlore.dev> <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332158#discussion_r1703046549
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [ numpy ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    numba
> +    pandas
> +  ];

```suggestion
  ];
  
  pythonImportsCheck = [ "numpy_groupies" ];
```
Could you add `pythonImportsCheck` for a smoke test?

> pythonImportsCheck is set. This is still a good smoke test even if pytestCheckHook is set.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
