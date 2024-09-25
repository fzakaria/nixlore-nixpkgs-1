From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi - predicted wheel urls return error 404 and pypi.org resets connection
Date: Wed, 25 Sep 2024 09:52:12 +0000
Message-ID: <344218.c2373610594@nixpkgs.nixlore.dev>
In-Reply-To: <344218@nixpkgs.nixlore.dev>
References: <344218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344218#issuecomment-2373610594
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: It's [not yet clear](https://pip.pypa.io/en/stable/topics/secure-installs/#hash-checking-mode) to me what the hash in fetchpypi is supposed to be, only that it is used to query i. e. `https://tarballs.nixos.org//sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d` (see below). Got the value for experiments from https://pypi.org/project/cffi/#copy-hash-modal-937f0464-5e05-4fd4-be16-545240050777

Interpreting https://packaging.python.org/en/latest/specifications/platform-compatibility-tags/ I'd say this is what is said there:

`pname = "cffi"; version = "1.17.1"; abi = "cp311"; platform = "manylinux2014_x86_64"; python="cp311-manylinux_2_17_x86_64"; format="wheel"; ` although the url we generate from that seems to be even more off from the one used by the package index (first of two code examples below).

As a reminder, Pypi uses that url here: https://files.pythonhosted.org/packages/ff/6b/d45873c5e0242196f042d555526f92aa9e0c32355a1be1ff8c27f077fd37/cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl

Except from the wrong url prefix (seems to be some kind of hex combo plus a hash from first glance) and the wrong separator `_` in below output instead of `.` in Pypi here an approximation of what we generate currently:

```
nix-repl> :lf .#
warning: Git tree '/home/nixos/.nix-config' is dirty
Added 21 variables.

nix-repl> inputs.latest.legacyPackages.x86_64-linux.fetchPypi { pname = "cffi"; version = "1.17.1"; hash = "sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d";
            abi = "cp311"; platform = "manylinux2014_x86_64"; python="cp311-manylinux_2_17_x86_64"; format="wheel"; }
«derivation /nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv»

nix-repl> inputs.latest.legacyPackages.x86_64-linux.fetchPypi { pname = "cffi"; version = "1.17.1"; hash = "sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d";
            abi = "cp311-manylinux_2_17_x86_64"; platform = "manylinux2014_x86_64"; python="cp311"; format="wheel"; }
«derivation /nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv»



[nixos@DANIELKNB1:~/.nix-config]$ nix-store -r /nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv
this derivation will be built:
  /nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv
building '/nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv'...
error checking the existence of https://tarballs.nixos.org//sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d:
curl: (6) Could not resolve host: tarballs.nixos.org

trying https://files.pythonhosted.org/packages/py2.py3/c/cffi/cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
error: cannot download cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl from any mirror
error: builder for '/nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv' failed with exit code 1;
       last 14 log lines:
       > error checking the existence of https://tarballs.nixos.org//sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d:
       > curl: (6) Could not resolve host: tarballs.nixos.org
       >
       > trying https://files.pythonhosted.org/packages/py2.py3/c/cffi/cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > error: cannot download cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl from any mirror
       For full logs, run 'nix log /nix/store/c4yfnpmwy1b9r48x4q0h4jiyhxrqxipl-cffi-1.17.1-cp311-manylinux_2_17_x86_64-cp311-manylinux2014_x86_64.whl.drv'.

[nixos@DANIELKNB1:~/.nix-config]$ nix-store -r /nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv
this derivation will be built:
  /nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv
building '/nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv'...
error checking the existence of https://tarballs.nixos.org//sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d:
curl: (6) Could not resolve host: tarballs.nixos.org

trying https://files.pythonhosted.org/packages/py2.py3/c/cffi/cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
error: cannot download cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl from any mirror
error: builder for '/nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv' failed with exit code 1;
       last 14 log lines:
       > error checking the existence of https://tarballs.nixos.org//sha256:610faea79c43e44c71e1ec53a554553fa22321b65fae24889706c0a84d4ad86d:
       > curl: (6) Could not resolve host: tarballs.nixos.org
       >
       > trying https://files.pythonhosted.org/packages/py2.py3/c/cffi/cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: files.pythonhosted.org
       > error: cannot download cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl from any mirror
       For full logs, run 'nix log /nix/store/7pjakcribbkz3z3j21z5fxr0zwgyz80f-cffi-1.17.1-cp311-cp311-manylinux_2_17_x86_64-manylinux2014_x86_64.whl.drv'.
```
