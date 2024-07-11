From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nodriver: init at 0.34
Date: Thu, 11 Jul 2024 09:42:25 +0000
Message-ID: <326242.rc1673729861@nixpkgs.nixlore.dev>
In-Reply-To: <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
References: <326242@nixpkgs.nixlore.dev> <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326242#discussion_r1673729861
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nodriver/default.nix b/pkgs/development/python-modules/nodriver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "nodriver"
> +  ];
> +

```suggestion
  # no tests
  doCheck = false;
```
It is recommended to explicitly disable tests in python modules.

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
