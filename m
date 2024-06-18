From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `torch.compile` fails because it does not find `ldconfig -p`
Date: Tue, 18 Jun 2024 19:04:12 +0000
Message-ID: <320854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320854
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to optimize a machine learning with `torch.compile` for a GPU creates an error because `ldconfig -p` is not found.
Here's the precise error:
```
torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
CalledProcessError: Command '['ldconfig', '-p']' returned non-zero exit status 1.
```

### Steps To Reproduce
On a computer with `pytorch` and an enabled NVidia GPU, try to run the following python program:
```python
import torch
import torch.nn as nn

torch.cuda.set_device(0)


class Simple(nn.Module):
    def __init__(self):
        super().__init__()
        self.ff = nn.Linear(8, 8)
        self.cc = nn.Conv2d(10, 10, kernel_size=3, padding="same")

    @torch.compile
    def forward(self, x):
        x = self.ff(x)
        x = self.cc(x)
        return x


simple = Simple().to("cuda")
x = torch.rand((1, 10, 8, 8)).to("cuda")
simple(x)

```
### Expected behavior
The program should complete successfully.

### Additional context
This reminds me of another issue I raised on not having `ldconfig -p` in a `pytorch` environment, https://github.com/NixOS/nixpkgs/issues/285307

### Notify maintainers
@NixOS/cuda-maintainers @SomeoneSerge @Madouura 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.215, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320854
