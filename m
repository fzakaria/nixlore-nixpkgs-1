From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sat, 13 Jan 2024 06:24:12 +0000
Message-ID: <275701.c1890339414@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1890339414
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the environment tests. No new test needed, I just changed the assertion to match the new behavior of `sys.prefix`. 

However, the mypy test is failing. The `mypy` command goes through several layers of wrappers, and it doesn't work. The test effectively does this:

```shell
/nix/store/2h11hiyd3k2mh88hiwbm32ybd2j5sr8q-python3-3.10.12-env/bin/mypy /nix/store/h4pb8wxx055rl4y0scird5m5zqfifzpr-myscript.py
/nix/store/h4pb8wxx055rl4y0scird5m5zqfifzpr-myscript.py:1: error: Cannot find implementation or library stub for module named "typeddep.util"  [import]
/nix/store/h4pb8wxx055rl4y0scird5m5zqfifzpr-myscript.py:1: note: See https://mypy.readthedocs.io/en/stable/running_mypy.html#missing-imports
/nix/store/h4pb8wxx055rl4y0scird5m5zqfifzpr-myscript.py:1: error: Cannot find implementation or library stub for module named "typeddep"  [import]
```

But if you invoke mypy though the python interpreter, it works fine, because *that* wrapper goes straight to the underlying python executable:

```shell
/nix/store/2h11hiyd3k2mh88hiwbm32ybd2j5sr8q-python3-3.10.12-env/bin/python -m mypy /nix/store/h4pb8wxx055rl4y0scird5m5zqfifzpr-myscript.py
Success: no issues found in 1 source file
```

The test passes on the master branch because `sitecustomize.py` fixes things up after the fact. (See [this comment](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/tests.nix#L112).) I think the proper fix would be somewhere in the mypy package, but I'm still scratching my head on what it might be. I don't really understand all the wrapping in the mypy command.
