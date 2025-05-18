From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sun, 18 May 2025 00:05:13 +0000
Message-ID: <361155.c2888647571@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2888647571
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwillikers / @FliegendeWurst 

So I know why the tests wont pass.

There are two tests - `tests/test_rarfile.py`, and `tests/test_unrarlib.py`. 

`test_unrarlib.py` will pass - it only checks for some version numbers in the library itself.

`test_rarfile.py` wont pass because it is trying to test some actual .rar files that are not in the `src = fetchPypi` tarball. 

The .rar files here: https://github.com/noaione/unrar2-cffi/tree/v0.4.0/tests are not included in the tarball from pypi.

They are in the src if `fetchFromGithub` is used, but that threw a bunch of GCC errors about missing header files.

If there was some way to grab the raw files from github for the tests and put them in place in the build location I bet both tests would pass. If that is not an option then using `checkPhase` rather than `pytestCheckHook` works if you specify the one test, ala:

```
  checkPhase = ''
    runHook preCheck

    pytest -vvv tests/test_unrarlib.py

    runHook postCheck
  '';
```

Which ends up like:

```
...
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0 -- /nix/store/99hl269v1igvjbp1znfk5jcarhzgy822-python3-3.12.8/bin/python3.12
cachedir: .pytest_cache
rootdir: /build/unrar2_cffi-0.4.0
configfile: pyproject.toml
collected 2 items                                                              

tests/test_unrarlib.py::test_rar_version PASSED                          [ 50%]
tests/test_unrarlib.py::test_unrar_version PASSED                        [100%]

============================== 2 passed in 0.02s ===============================
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: unrar.cffi
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/2xlnnnvz1xr5ry90rxfikk6j2zdw50xw-python3.12-unrar2-cffi-0.4.0
```

The extra `-vvv` is optional there, I just had the extra verbosity up to get more info.
