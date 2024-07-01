From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.deepsparse: init at 1.8.0
Date: Mon, 01 Jul 2024 07:42:58 +0000
Message-ID: <287857.c2199460329@nixpkgs.nixlore.dev>
In-Reply-To: <287857@nixpkgs.nixlore.dev>
References: <287857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287857#issuecomment-2199460329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It still fails because the `arch.bin` binary does not end up at the expected place.

The binary file was actually present at the correct location but not correctly patched.
I added `autoPatchelfHook` and it now goes a little further.
It currently fails with:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: deepsparse
[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery.
/nix/store/x378lsb7pkd397mvk53p7vzw7y9kgyiz-python-imports-check-hook.sh/nix-support/setup-hook: line 10:  1568 Illegal instruction     (core dumped) /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/bin/python3.11 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```
