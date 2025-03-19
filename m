From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.click-option-group
Date: Wed, 19 Mar 2025 14:50:24 +0000
Message-ID: <389624.c2736927421@nixpkgs.nixlore.dev>
In-Reply-To: <389624@nixpkgs.nixlore.dev>
References: <389624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389624#issuecomment-2736927421
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also breaking the package `synadm-0-47`
```
error: builder for '/nix/store/2zjplm6vi0b4c96pcc3zga1q75pqi9ij-python3.12-click-option-group-0.5.6.drv' failed with exit code 1;
       last 25 log lines:
       >
       > =================================== FAILURES ===================================
       > ______________________ test_missing_group_decl_first_api _______________________
       >
       > runner = <click.testing.CliRunner object at 0x7ffff652cb60>
       >
       >     def test_missing_group_decl_first_api(runner):
       >         @click.command()
       >         @click.option('--hello1')
       >         @optgroup.option('--foo')
       >         @optgroup.option('--bar')
       >         @click.option('--hello2')
       >         def cli(**params):
       >             pass
       >
       >         result = runner.invoke(cli, ['--help'])
       >
       > >       assert result.exception
       > E       assert None
       > E        +  where None = <Result okay>.exception
       >
       > tests/test_click_option_group.py:111: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_click_option_group.py::test_missing_group_decl_first_api - assert None
       > ========================= 1 failed, 30 passed in 0.36s =========================
       For full logs, run 'nix log /nix/store/2zjplm6vi0b4c96pcc3zga1q75pqi9ij-python3.12-click-option-group-0.5.6.drv'.
error: 1 dependencies of derivation '/nix/store/c65bmdi80aw6cqz22nabalmi3fpjm7c4-synadm-0.47.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gj9sb581fb4jgsvr260aif2hmmvzg51h-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s05yid1gdsb64awpa304fqd57balxhj6-synadm-0.47_fish-completions.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-notify_push-1.0.0.drv-3/build/source/target/x86_64-unknown-linux-gnu/release/deps"': Directory not empty
error: 1 dependencies of derivation '/nix/store/lbdrph8g1hcww46q70rcv3nv0qi1wakx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7x52ar5s3jvkva2wi19laj4s4xry6jym-nixos-system-nixos-25.05.20250318.b6eaf97.drv' failed to build
```
