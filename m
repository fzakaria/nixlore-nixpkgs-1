From: "0poss" <0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.path
Date: Thu, 16 Jan 2025 23:35:01 +0000
Message-ID: <374401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374401
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

1. Run `sudo sysctl kernel.unprivileged_userns_clone=0`
2. Build `python312Packages.path`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
=================================== FAILURES ===================================
____________________________ TestBasics.test_group _____________________________

self = <test_path.TestBasics object at 0x7ffff6538b90>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_group0')

    @pytest.mark.skipif("not hasattr(Path, 'group')")
    def test_group(self, tmpdir):
        file = Path(tmpdir).joinpath('file').touch()
>       assert isinstance(file.group(), str)

test_path.py:311: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = Path('/build/pytest-of-nixbld/pytest-0/test_group0/file')

    def group(self, *, follow_symlinks=True):
        """
        Return the group name of the file gid.
        """
        gid = self.stat(follow_symlinks=follow_symlinks).st_gid
>       return grp.getgrgid(gid).gr_name
E       KeyError: 'getgrgid(): gid not found: 30000'

path/__init__.py:1239: KeyError
=========================== short test summary info ============================
FAILED test_path.py::TestBasics::test_group - KeyError: 'getgrgid(): gid not found: 30000'
=================== 1 failed, 133 passed, 8 skipped in 6.76s ===================
```
### Additional context

The test `test_group` fails when user namespaces are disabled (see steps to reproduce). This is related to #287194.
I am unsure if I should make a PR which adds an argument `with_userns` in the derivation, or if I should straight away add `"test_group"` to `disabledTests` in [python-modules/path/default.nix](https://github.com/NixOS/nixpkgs/blob/4bbb7630d8211ca57c8d67ad75f2ca7100f6d248/pkgs/development/python-modules/path/default.nix#L34-L38).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.11 (Vicuna), 24.11.20250110.1dab772`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/ynjyhwksmz6rxipx3r0h8gyj42lvd4ak-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374401
