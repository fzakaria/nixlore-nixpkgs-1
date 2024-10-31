From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scienceplots: init at 2.1.1
Date: Thu, 31 Oct 2024 14:06:55 +0000
Message-ID: <318346.rc1824540079@nixpkgs.nixlore.dev>
In-Reply-To: <318346.patch.37ffc6ef5dd5@nixpkgs.nixlore.dev>
References: <318346@nixpkgs.nixlore.dev> <318346.patch.37ffc6ef5dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318346#discussion_r1824540079
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scienceplots/default.nix b/pkgs/development/python-modules/scienceplots/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ matplotlib ];
> +
> +  pythonImportsCheck = [ "scienceplots" ];
> +

```suggestion
  # no tests
  doCheck = false;
```
We highly recommend that you enable the test.
Please explicitly disable it with comments if you cannot run it.

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
