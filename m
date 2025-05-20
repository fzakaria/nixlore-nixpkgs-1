From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inform: 1.33 -> 1.34
Date: Tue, 20 May 2025 00:47:52 +0000
Message-ID: <408532.c2892594601@nixpkgs.nixlore.dev>
In-Reply-To: <408532@nixpkgs.nixlore.dev>
References: <408532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408532#issuecomment-2892594601
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are failing to build:

- python313Packages.emborg
- python313Packages.emborg.dist
- python313Packages.shlib
- python313Packages.shlib.dist

but those failures are unrelated to this change. Those builds were already failing:

```
❯ nix build github:NixOS/nixpkgs/master#python313Packages.shlib
error: builder for '/nix/store/kaik06a2i4rvzvx184ipl3bvcjpcaj50-python3.13-shlib-1.6.drv' failed with exit code 1;
       last 25 log lines:
       >         touch(d1d2f2)
       >
       >         # run test
       >         paths = ls(d1, select="**")
       >
       >         # check
       > >       assert set(str(f) for f in paths) == set(["d1", "d1/d1", "d1/d2"])
       > E       AssertionError: assert {'d1', 'd1/d1...', 'd1/d2/f2'} == {'d1', 'd1/d1', 'd1/d2'}
       > E
       > E         Extra items in the left set:
       > E         'd1/d1/f1'
       > E         'd1/d2/f2'
       > E         Use -v to get more diff
       >
       > tests/test_ls.py:250: AssertionError
       > =============================== warnings summary ===============================
       > conftest.py:3
       >   /private/tmp/nix-build-python3.13-shlib-1.6.drv-0/source/conftest.py:3: PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (collection_path: pathlib.Path)
       >   see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
       >     def pytest_ignore_collect(path):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_ls.py::test_ls_contrast - AssertionError: assert {'d1', 'd1/d1...', 'd1/d2/f2'} == {'d1', 'd1/d1', 'd...
       > =================== 1 failed, 107 passed, 1 warning in 0.45s ===================
       For full logs, run:
         nix log /nix/store/kaik06a2i4rvzvx184ipl3bvcjpcaj50-python3.13-shlib-1.6.drv
```

```
❯ hydra-check python313Packages.shlib
Build Status for python313Packages.shlib.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shlib.aarch64-darwin
✖ (Failed)             python3.13-shlib-1.6  2025-05-17  https://hydra.nixos.org/build/297456838
✖ (Failed)             python3.13-shlib-1.6  2025-05-05  https://hydra.nixos.org/build/296460302
✖ (Failed)             python3.13-shlib-1.6  2025-04-19  https://hydra.nixos.org/build/294901968
✖ (Failed)             python3.13-shlib-1.6  2025-04-03  https://hydra.nixos.org/build/293313945
✖ (Failed)             python3.13-shlib-1.6  2025-03-15  https://hydra.nixos.org/build/292227108
✖ (Failed)             python3.13-shlib-1.6  2025-02-23  https://hydra.nixos.org/build/290529312
✖ (Failed)             python3.13-shlib-1.6  2025-02-12  https://hydra.nixos.org/build/289448000
✖ (Dependency failed)  python3.13-shlib-1.6  2025-02-07  https://hydra.nixos.org/build/288040247
✖ (Dependency failed)  python3.13-shlib-1.6  2025-01-20  https://hydra.nixos.org/build/285805604
✖ (Dependency failed)  python3.13-shlib-1.6  2025-01-15  https://hydra.nixos.org/build/285070768

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shlib.aarch64-darwin/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shlib.aarch64-darwin/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shlib.aarch64-darwin/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...
Error: HTTP status client error (404 Not Found) for url (https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shlib.aarch64-darwin/latest-finished)
```

Specifically, all 4 were already failing because of https://github.com/KenKundert/shlib/issues/4.
