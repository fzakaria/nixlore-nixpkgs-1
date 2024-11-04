From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.h5py-mpi
Date: Mon, 04 Nov 2024 10:28:22 +0000
Message-ID: <353624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353624
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.h5py-mpi` fails to build on nixpkgs master (efd6331c95521d24bc7802fc380af9509cf44a15). Note that `python3Packages.h5py` is fine.
The build failure was introduced with h5py's upgrade from 3.11.0 to 3.12.1.
I could trace it back with git bisect to 612942fb97418327a4674d53f4b39e27f283aa6a  (https://github.com/NixOS/nixpkgs/pull/345326).

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A python3Packages.h5py-mpi`

### Build log
```
Creating a wheel...
* Getting build dependencies for wheel...
/build/h5py-3.12.1/api_gen.py:78: SyntaxWarning: invalid escape sequence '\.'
  PATTERN = re.compile("""(?P<mpi>(MPI)[ ]+)?
/build/h5py-3.12.1/api_gen.py:91: SyntaxWarning: invalid escape sequence '\*'
  SIG_PATTERN = re.compile("""
/build/h5py-3.12.1/setup_configure.py:48: SyntaxWarning: invalid escape sequence '\d'
  m = re.match('(\d+)\.(\d+)\.(\d+)(?:\.\d+)?$', s)

ERROR Missing dependencies:
        mpi4py==3.1.6; python_version >= "3.12"

```
### Additional context

Add any other context about the problem here.

### Notify maintainers
CC @doronbehar

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353624
