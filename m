From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shell-gpt: Add litellm (Ollama support)
Date: Mon, 27 Jan 2025 03:48:55 +0000
Message-ID: <377201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377201
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The package should include litellm so it can be used with Ollama as per the [wiki](https://github.com/TheR1D/shell_gpt/wiki/Ollama).

### Steps to reproduce

1. `nix shell nixpkgs#shell-gpt`
2. Set this in your ``~/.config/shell_gpt/.sgptrc`
```
DEFAULT_MODEL=ollama/<some_model>
OPENAI_USE_FUNCTIONS=false
USE_LITELLM=true
OPENAI_API_KEY=anything
```
3. Run `sgpt "Some prompt"`.

### Expected behaviour

It should run the prompt on ollama.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/q1ghnwz7zlcnhpgmxg7a3m4sbdvhpnnm-shell-gpt-1.4.4/bin/.sgpt-wrapped", line 6, in <module>
    from sgpt import cli
  File "/nix/store/q1ghnwz7zlcnhpgmxg7a3m4sbdvhpnnm-shell-gpt-1.4.4/lib/python3.12/site-packages/sgpt/__init__.py", line 1, in <module>
    from .app import main as main
  File "/nix/store/q1ghnwz7zlcnhpgmxg7a3m4sbdvhpnnm-shell-gpt-1.4.4/lib/python3.12/site-packages/sgpt/app.py", line 13, in <module>
    from sgpt.handlers.chat_handler import ChatHandler
  File "/nix/store/q1ghnwz7zlcnhpgmxg7a3m4sbdvhpnnm-shell-gpt-1.4.4/lib/python3.12/site-packages/sgpt/handlers/chat_handler.py", line 13, in <module>
    from .handler import Handler
  File "/nix/store/q1ghnwz7zlcnhpgmxg7a3m4sbdvhpnnm-shell-gpt-1.4.4/lib/python3.12/site-packages/sgpt/handlers/handler.py", line 22, in <module>
    import litellm  # type: ignore
    ^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'litellm'
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250122.606996d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/whdhznc2yrbba09ifd68zksqpq5w930k-source`
```
### Notify maintainers
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
cc: @MGlolenstine

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377201
