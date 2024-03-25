From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Mon, 25 Mar 2024 13:50:29 +0000
Message-ID: <282912.r1957812417@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#pullrequestreview-1957812417
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282912` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- healthchecks

  4 packages built:

- python311Packages.oncalendar
- python311Packages.oncalendar.dist
- python312Packages.oncalendar
- python312Packages.oncalendar.dist

Log of failing package build - seems to be related to Django
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/y6jkfqpd039xfn58x0fzspb75k3z0yzg-Django-5.0.3.tar.gz
source root is Django-5.0.3
setting SOURCE_DATE_EPOCH to timestamp 1709538012 of file Django-5.0.3/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/l5hgajm6q1vjljpp2qds0pwdmczs1d4l-django_5_set_zoneinfo_dir.patch
patching file django/conf/__init__.py
Hunk #1 succeeded at 219 (offset 11 lines).
applying patch /nix/store/z35pn5wb782avayp6wq20is3p63yjhjp-django_5_tests_pythonpath.patch
patching file tests/admin_scripts/tests.py
Hunk #1 succeeded at 127 (offset 1 line).
applying patch /nix/store/5wjqdy1ypzp6arp248sms0lgl96d4brd-django_5_disable_failing_tests.patch
patching file tests/settings_tests/tests.py
applying patch /nix/store/37xlyriwr23xsw606ka37jb6xq0yp3ls-bc8471f0aac8f0c215b9471b594d159783bac19b.patch
patching file tests/test_utils/tests.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_utils/tests.py.rej
```
