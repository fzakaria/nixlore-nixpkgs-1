From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.hacking: 6.1.0 -> 7.0.0
Date: Mon, 26 Aug 2024 19:08:54 +0000
Message-ID: <337223.rc1731690053@nixpkgs.nixlore.dev>
In-Reply-To: <337223.rc1730434534@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev> <337223.rc1730434534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223#discussion_r1731690053
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
> @@ -7,29 +7,32 @@
> [...]
>  
>    postPatch = ''
>      sed -i 's/flake8.*/flake8/' requirements.txt
> -    substituteInPlace hacking/checks/python23.py \
> -      --replace 'H236: class Foo(object):\n    __metaclass__ = \' 'Okay: class Foo(object):\n    __metaclass__ = \'
> -    substituteInPlace hacking/checks/except_checks.py \
> -      --replace 'H201: except:' 'Okay: except:'
>    '';

Hello @SuperSandro2000, thanks for the review!

Unfortunately we cannot. Because if I remove this substitution and replace it by pythonRelaxDeps, stestr will fail because a test in hacking is [trying to parse the requirements.txt file](https://github.com/openstack/hacking/blob/ad22d7ce9614ad6eb6715e35c2111874b615bba1/hacking/tests/test_doctest.py#L74C32-L74C49).

And it will result with a `pkg_resources.VersionConflict` error.
```
=========================
Failures during discovery
=========================
--- import errors ---
Failed to call load_tests:
Traceback (most recent call last):
  File "/nix/store/53kwxjyrlpj47nhv6w8hv4kaa8x6rmka-python3-3.11.9/lib/python3.11/unittest/loader.py", line 138, in loadTestsFromModule
    return load_tests(self, tests, pattern)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/hacking-7.0.0/hacking/tests/test_doctest.py", line 78, in load_tests
    check = entry.load()
            ^^^^^^^^^^^^
  File "/nix/store/jdylj8vphfpfcc11p1aj3i9912jm7mgb-python3.11-setuptools-72.1.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 2770, in load
    self.require(*args, **kwargs)  # type: ignore
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jdylj8vphfpfcc11p1aj3i9912jm7mgb-python3.11-setuptools-72.1.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 2798, in require
    items = working_set.resolve(reqs, env, installer, extras=self.extras)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jdylj8vphfpfcc11p1aj3i9912jm7mgb-python3.11-setuptools-72.1.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 896, in resolve
    dist = self._resolve_dist(
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jdylj8vphfpfcc11p1aj3i9912jm7mgb-python3.11-setuptools-72.1.0/lib/python3.11/site-packages/pkg_resources/__init__.py", line 942, in _resolve_dist
    raise VersionConflict(dist, req).with_context(dependent_req)
pkg_resources.VersionConflict: (flake8 7.1.0 (/nix/store/3n40f271sb4ws37sc1llwkj6f7gxzk5l-python3.11-flake8-7.1.0/lib/python3.11/site-packages), Requirement.parse('flake8~=7.1.1'))
```
