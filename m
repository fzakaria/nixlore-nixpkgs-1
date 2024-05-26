From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fmm: fix build on Python 3.12+
Date: Sun, 26 May 2024 03:32:21 +0000
Message-ID: <314704.c2132048897@nixpkgs.nixlore.dev>
In-Reply-To: <314704@nixpkgs.nixlore.dev>
References: <314704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314704#issuecomment-2132048897
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fipy` failures appear unrelated:

```console
error: builder for '/nix/store/kwxjkl0851p161y9h5i6v89n7kaivhc5-python3.12-fipy-3.4.4.drv' failed with exit code 1;
       last 10 log lines:
       >     return get_versions()["version"]
       >            ^^^^^^^^^^^^^^
       >   File "/build/source/versioneer.py", line 1412, in get_versions
       >     cfg = get_config_from_root(root)
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/versioneer.py", line 342, in get_config_from_root
       >     parser = configparser.SafeConfigParser()
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
       > /nix/store/awyrbj9n0di7b7dx1w7w98iyk4i3k9pn-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/kwxjkl0851p161y9h5i6v89n7kaivhc5-python3.12-fipy-3.4.4.drv'.
error: builder for '/nix/store/c3pgkryarhdxg4lvrxc9g3wb604dhjbr-python3.11-fipy-3.4.4.drv' failed with exit code 1;
       last 10 log lines:
       >        2.2          2.5       ]
       >
       >
       > ----------------------------------------------------------------------
       > Ran 361 tests in 12.245s
       >
       > FAILED (failures=1)
       > !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
       > Skipped 83 doctest examples because the `tvtk` package cannot be imported
       > !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
       For full logs, run 'nix log /nix/store/c3pgkryarhdxg4lvrxc9g3wb604dhjbr-python3.11-fipy-3.4.4.drv'.
```
