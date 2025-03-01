From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Sat, 01 Mar 2025 18:06:40 +0000
Message-ID: <291176.rc1976467174@nixpkgs.nixlore.dev>
In-Reply-To: <291176.rc1836712264@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.rc1836712264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1976467174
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

> You could try `disabledTests = [ "test_cli_format" ]`. Unless there are more tests named `test_cli_format`.

Why? The only test I would like to run is `test_cli_format`. Using `disabledTests`, I'll have to blacklist all other tests prefixed with `test_`.
