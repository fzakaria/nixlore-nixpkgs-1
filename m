From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 03 Feb 2025 17:57:24 +0000
Message-ID: <376129.c2631690372@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2631690372
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `torchtnt-nightly` directly as input causes tests to fail immediately

```nix
{ torchtnt-nightly }:
buildPythonPackage {
  # ...
  dependencies = [
    torchtnt-nightly
    typing-extensions
  ];
}
```

```console
> =========================== short test summary info ============================
> ERROR tests/tools/test_flops.py
> ERROR tests/tools/test_module_summary.py
> !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
> ================== 1 deselected, 1 warning, 2 errors in 1.63s ==================
error: build of '/nix/store/1jx7cmyhhrpx52ryq93463m718sdnki6-python3.12-torcheval-0.0.6.drv' on 'ssh-ng://rosetta-builder' failed: builder for '/nix/store/1jx7cmyhhrpx52ryq93463m718sdnki6-python3.12-torcheval-0.0.6.drv' failed with exit code 2;
       last 25 log lines:
       > E   ImportError: cannot import name 'is_torch_version_geq_1_13' from 'torchtnt.utils.version' (/nix/store/mhzrnmh20f4kild55i233yzg71ywy24d-python3.12-torchtnt-nightly-2024.8.1/lib/python3.12/site-packages/torchtnt/utils/version.py)
```

When overriden to use the version I had picked out, the tests pass.
```nix
{ torchtnt-nightly }:
let
  torchtnt = torchtnt-nightly.overridePythonAttrs rec {
    pname = "torchtnt-nightly";
    version = "2023.1.25";
    src = fetchPypi {
      inherit pname version;
      hash = "sha256-eFouZgdVQaqrXIKLY7geLV8GEVPGu6IHKIPK6aLJH8w=";
    };
  };
in
buildPythonPackage {
  # ...
  dependencies = [
    torchtnt
    typing-extensions
  ];
}
```

```console
$ nix-build -A python3Packages.torcheval --system aarch64-linux                 
/nix/store/sxcy8l7isk1ynxhg406zvkymv58d1lx6-python3.12-torcheval-0.0.6
```
