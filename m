From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: The great pythonOlder purge
Date: Thu, 16 May 2024 19:05:15 +0000
Message-ID: <312288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312288
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This issue aim to track a series of pull requests to drop support for old python 3 version that have reached end of life (python3 < `3.8`). The goal of this maneuver is to simplify some python packages from theses outdated conditionals behaviors. It would also mean dropping packages that were mean for theses version such as `functools32` or `enum34`

In the current state, there is many affected packages that needs the mentioned cleanup:

| **python version** | 3.0  | 3.2  | 3.3  | 3.4  | 3.5  | 3.6  | 3.7  | 3.8 |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :----- |
| **packages affected** | 3 | 2 | 17 | 28 | 106 | 554 | 2001| 1119 |

Meanwhile, nixpkgs does not support `python38Packages` at top level, and only the support for Python `3.11` and `3.12` is continuously guaranteed (at the date of writing).

As i discussed with @wegank, we came to the conclusion that it would be better to split this pull requests into manageable chunks that affects < 200 files each.

![image](https://github.com/NixOS/nixpkgs/assets/53050011/bbc7372a-7a8d-49d5-b43d-f65a33ccce36)

> see: [Status of Python versions](https://devguide.python.org/versions/)

from `PyPI` website, they also *currently support python 3.10, 3.9, and 2.7.*

I am unsure on how to treat python 2.7 packages, and open for discussions about it.

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312288
