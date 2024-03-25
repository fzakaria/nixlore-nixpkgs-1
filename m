From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: papis
Date: Mon, 25 Mar 2024 10:58:29 +0000
Message-ID: <298051.c2017731257@nixpkgs.nixlore.dev>
In-Reply-To: <298051@nixpkgs.nixlore.dev>
References: <298051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298051#issuecomment-2017731257
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it fails [here][1].

Trying from the latest revision via following overlay doesn't help either
```nix
papis = prev.papis.overrideAttrs (
  old: {
    src = prev.fetchFromGitHub {
      owner = "papis";
      repo = "papis";
      rev = "f539035";
      sha256 = "S0weQVzfU+ni3i42kBrau0MnFFrD6bcGPJDfcbMIQmg=";
    };
  }
);
```
```sh
error: builder for '/nix/store/61y8bsw35af0aa0andm1gidy3j28smjd-python3.11-papis-0.13.drv' failed with exit code 1;
       last 10 log lines:
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Removing setuptoolsCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/s8gr0b2h99sl5sqadfxmyn94a33nwkqi-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tools/update-pypi.sh
       > Running phase: patchPhase
       > substitute(): ERROR: file 'setup.cfg' does not exist
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/61y8bsw35af0aa0andm1gidy3j28smjd-python3.11-papis-0.13.drv'.
```

Maybe this all is related to [this issue][2].

[1]: https://github.com/papis/papis/blob/v0.13/tests/test_config.py#L184
[2]: https://github.com/NixOS/nixpkgs/issues/214822
