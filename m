From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Thu, 24 Sep 2026 16:17:11 +0000
Message-ID: <417836.c5817876934@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-5817876934
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from direct invocation of `pytest`, we also need the help of `--import-mode`.

This PR now teaches `pytestCheckHook` to take `pytestImportMode`, which defaults to `importlib`, the cleanest mode of the three (`prepend`, `append`, `importlib`) which imports test modules without altering `sys.paths`.
However, a typical regression of `--import-mode=importlib` is the inability to import helper modules not installed.

Some packages like `python3Packages.pycodestyle` and `python3Packages.cffi` places a helper module `testing` in their project root, which won't be installed, but the test modules would import like `import testing`.
A worked workaround is to use `pytestImportMode = "append"`, which appends the CWD to `sys.path`, giving it lower precedence than the installed modules.

`pytestImportMode = "append"` also has its problem. `python3Packages.buildcatrust` would fail with
```
python3.14-buildcatrust> ______________ ERROR collecting buildcatrust/tests/test_types.py _______________
python3.14-buildcatrust> import file mismatch:
python3.14-buildcatrust> imported module 'buildcatrust.tests.test_types' has this __file__ attribute:
python3.14-buildcatrust>   /nix/store/yk6jgp3hpa0vhxa2f1kfsgpzv96frs1v-python3.14-buildcatrust-0.5.1/lib/python3.14/site-packages/buildcatrust/tests/test_types.py
python3.14-buildcatrust> which is not the same as the test file we want to collect:
python3.14-buildcatrust>   /build/buildcatrust-0.5.1/buildcatrust/tests/test_types.py
python3.14-buildcatrust> HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
```
when built with `pytestImportMode = "append"`, but build fine with `pytestImportMode = "importlib"`.
