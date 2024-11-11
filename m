From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Nov 2024 21:43:05 +0000
Message-ID: <291176.rc1837240209@nixpkgs.nixlore.dev>
In-Reply-To: <291176.rc1836712264@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.rc1836712264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1837240209
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [
> +    "tests/test_cli.py"
> +    "-k"
> +    "test_cli_format"

The problem is that `test_cli_format` in `tests/test_cli.py` is the only test case that doesn't require an internet connection.

Should I turn off all the tests via `doCheck = false`?
