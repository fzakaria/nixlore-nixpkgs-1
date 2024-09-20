From: "Jonas-Finkler" <Jonas-Finkler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python311Packages.triton_2.1.0_=E2=86=92_3.1.0?=
Date: Fri, 20 Sep 2024 09:16:00 +0000
Message-ID: <343218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343218
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: python311Packages.triton
- Latest released version: 3.1.0

- Current version on the unstable channel: 2.1.0
- Current version on the stable/release channel: 2.1.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@SomeoneSerge @Madouura

-----

Note for maintainers: Please tag this issue in your PR.

---

Hi,
I noticed, that pytorch expects a more recent version of triton.
When compiling for cuda, it tries to import `triton.compiler.compiler.triton_key`, which is not implemented in triton-2.1.0.
The error can be reproduced with the following script
```python
import torch 

@torch.compile
def test_function(x):
    return torch.mean(x)

x = torch.rand((100, 100)).to("cuda")
print(test_function(x))
```
Which raises the exception
```shell
ImportError: cannot import name 'triton_key' from 'triton.compiler.compiler'
```
The latest release tag in the [triton github repository](https://github.com/triton-lang/triton) is 2.1.0.
However, branches for later versions exist up to release/3.1.x.
[Pypi](https://pypi.org/project/triton/) currently packages version 3.0.0.

The packaging of triton is rather complicated and I did not manage to get anything even close to working.
It would be great if someone with more experience could have a look at this.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343218
