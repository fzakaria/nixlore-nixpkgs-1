From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Tue, 15 Oct 2024 02:58:40 +0000
Message-ID: <346397.rc1800347799@nixpkgs.nixlore.dev>
In-Reply-To: <346397.rc1799967950@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev> <346397.rc1799967950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#discussion_r1800347799
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -113,6 +114,11 @@ buildPythonPackage rec {
>        # don't run benchmarks
>        "test_import_time"
>      ]
> +    # these tests fail with python310 but succeeds with 11+
> +    ++ lib.optionals isPy310 [

```nix
$ for i in python3{9,10,11,12,13}Packages.aiohttp; do nix-build --no-out-link -A $i; done
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: ipython-8.27.0 not supported for interpreter python3.9
/nix/store/j55np66p2kgj7m76g0kfbafb1wycxnnm-python3.10-aiohttp-3.10.5
/nix/store/i99cdds80c0f84bzsrmrwy2k6ik9crji-python3.11-aiohttp-3.10.5
/nix/store/i1csas85j560pbv182h9wkxlxqjscgqi-python3.12-aiohttp-3.10.5
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: mypy-1.11.2 not supported for interpreter python3.13
```
py39 is incompatible
