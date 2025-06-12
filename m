From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.smolagents: cannot import name 'InferenceClientModel'
Date: Thu, 12 Jun 2025 21:18:50 +0000
Message-ID: <416259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416259
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

when importing `InferenceClientModel` the error shows up even tho it's not a deprecated method and still can be found in the documentation which made me to believe it's more of a packaging issue rather than a **smolagents issue**

### Steps to reproduce

using example code here:
```python

from smolagents import CodeAgent, InferenceClientModel
```
for the full picture of what i was trying to do you can use this:
```python
from smolagents import CodeAgent, InferenceClientModel

model_id = "meta-llama/Llama-3.3-70B-Instruct" 

model = InferenceClientModel(model_id=model_id, token="<YOUR_HUGGINGFACEHUB_API_TOKEN>") # You can choose to not pass any model_id to InferenceClientModel to use a default model
# you can also specify a particular provider e.g. provider="together" or provider="sambanova"
agent = CodeAgent(tools=[], model=model, add_base_tools=True)

agent.run(
    "Could you give me the 118th number in the Fibonacci sequence?",
)
```
### Expected behaviour

For the import to work without any errors as it's still included

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/home/masrkai/Programs/smolagents/ex.py", line 1, in <module>
    from smolagents import CodeAgent, InferenceClientModel
ImportError: cannot import name 'InferenceClientModel' from 'smolagents' (/nix/store/rfqc3d8ww1yz0fcvagb1s5f60d7i05xk-python3-3.12.10-env/lib/python3.12/site-packages/smolagents/__init__.py)
```
### Additional context

check https://github.com/search?q=repo%3Ahuggingface%2Fsmolagents%20InferenceClientModel&type=code
if you want to confirm it still exists inside smolagents library

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.10, NixOS, 25.05 (Warbler), 25.05.803471.4792576cb003`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`

### Notify maintainers

@fabaff @GaetanLepage @dotlambda

// i tagged who i saw committing code to this package (sorry if i have done it wrong)
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416259
