From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ultralytics: init at 8.3.85
Date: Sat, 08 Mar 2025 17:12:28 +0000
Message-ID: <388227.c2708400672@nixpkgs.nixlore.dev>
In-Reply-To: <388227@nixpkgs.nixlore.dev>
References: <388227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388227#issuecomment-2708400672
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, the error on aarch64-linux i get is related to the dependency check script rather than the package build process:
```
...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for ultralytics-8.3.85-py3-none-any.whl
       > Traceback (most recent call last):
       >   File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 102, in <module>
       >     tests = [test_requirement(requirement) for requirement in requirements]
       >              ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
       >   File "/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py", line 84, in test_requirement
       >     if requirement.specifier and package.version not in requirement.specifier:
       >                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/1i5v049shx4ghh2lr73x7khgjipnrvwk-python3.13-packaging-24.2/lib/python3.13/site-packages/packaging/specifiers.py", line 884, in __contains__
       >     return self.contains(item)
       >            ~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/1i5v049shx4ghh2lr73x7khgjipnrvwk-python3.13-packaging-24.2/lib/python3.13/site-packages/packaging/specifiers.py", line 917, in contains
       >     item = Version(item)
       >   File "/nix/store/1i5v049shx4ghh2lr73x7khgjipnrvwk-python3.13-packaging-24.2/lib/python3.13/site-packages/packaging/version.py", line 200, in __init__
       >     match = self._regex.search(version)
       > TypeError: expected string or bytes-like object, got 'NoneType'
       For full logs, run 'nix log /nix/store/lfrivnw044vckc7bqn51h0717wj0r7n6-python3.13-ultralytics-8.3.85.drv'.
```
