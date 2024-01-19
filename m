From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Fri, 19 Jan 2024 15:29:33 +0000
Message-ID: <281128.rc1459204216@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1452770948@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1452770948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1459204216
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "namex" ];
> +
> +  # This packages has no tests.
> +  doCheck = false;

I fear not. The hook crashes when there is no test:
```
Check whether the following modules can be imported: namex
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.7, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/namex-0.0.7
collecting ... ^Mcollected 0 items                                                              

============================ no tests ran in 0.00s =============================
/nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function context
```
