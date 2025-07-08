From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Tue, 08 Jul 2025 21:20:32 +0000
Message-ID: <421560.rc2193462884@nixpkgs.nixlore.dev>
In-Reply-To: <421560.rc2193442450@nixpkgs.nixlore.dev>
References: <421560@nixpkgs.nixlore.dev> <421560.rc2193442450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421560#discussion_r2193462884
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "rectangle-packer"
> +    "lxml"
> +  ];
> +
> +  pythonRemoveDeps = [ "pyqt6-qt6" ];
> +
> +  pythonImportsCheck = [ "beeref" ];
> +

It does, but it fails with:
```
beeref> Executing pytestCheckPhase
beeref> pytest flags: -m pytest
beeref> ============================= test session starts ==============================
beeref> platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
beeref> PyQt6 6.9.0 -- Qt runtime 6.9.0 -- Qt compiled 6.9.0
beeref> rootdir: /build/source
beeref> configfile: setup.cfg
beeref> plugins: qt-4.4.0, cov-6.1.1
beeref> collected 958 items                                                            
beeref> 
beeref> tests/actions/test_actions.py ...Fatal Python error: Aborted
beeref> 
beeref> Current thread 0x00007ffff7604740 (most recent call first):
beeref>   File "/build/source/tests/conftest.py", line 103 in qapp
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 891 in call_fixture_func
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 1140 in pytest_fixture_setup
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 1091 in execute
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 617 in _get_active_fixturedef
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 532 in getfixturevalue
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/fixtures.py", line 697 in _fillfixtures
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/python.py", line 1630 in setup
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 514 in setup
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 160 in pytest_runtest_setup
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 242 in <lambda>
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 341 in from_call
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 241 in call_and_report
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 126 in runtestprotocol
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/runner.py", line 113 in pytest_runtest_protocol
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
beeref>   File "/nix/store/p869j69dykjp39vcc02ka5lmaxkncdb6-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
beeref>   File "/nix/store/27q353293bpw41z784qz6cjjwp4mbrs6-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
beeref>   File "<frozen runpy>", line 88 in _run_code
beeref>   File "<frozen runpy>", line 198 in _run_module_as_main
beeref> 
beeref> Extension modules: PyQt6.QtCore, PyQt6.QtGui, PyQt6.QtWidgets, PyQt6.QtTest, lxml._elementpath, lxml.etree, rpack._core (total: 7)
beeref> /nix/store/dz0pl6cp1ddlkklrbjv924yrx2yy31qi-pytest-check-hook/nix-support/setup-hook: line 23:   348 Aborted                 (core dumped) /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13 "${flagsArray[@]}"

```
