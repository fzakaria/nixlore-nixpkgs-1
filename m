From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/open-webui: open-webui functions do not work if they require any deps outside of what the core app provides
Date: Thu, 03 Jul 2025 09:31:50 +0000
Message-ID: <422030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422030
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In `open-webui`, there is a feature called a [function](https://docs.openwebui.com/features/plugin/functions/). This is effectively a simple plugin system that allows the admin to insert arbitrary code into the frontend.

In my case, I'm getting this error:

```
[ERROR: Command '['/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12', '-m', 'pip', 'install', 'requests', 'tiktoken', 'cachetools', 'pydantic']' returned non-zero exit status 1.]
```

I am uncertain under what circumstances a function triggers this `pip` business. When adding the example function that pops up, there is no issue -- indicating that upstream is either attempting to automatically detect packages not present in its environment, or has a specific set of libraries they have allowlisted to not have to go through this process.

Incidentally, I DID try playing with overrideAttrs a bit, but nothing seemed to work. I'm not too familiar with NixOS's packaging of Python apps in particular.

I ran out of time to play with it today, but suggestions for workarounds would be appreciated. E.g., should I try building a python env and passing that in as a new python package?

### Steps to reproduce

- Setup `open-webui`
- Access web interface. Navigate to lower-left User icon -> Admin panel -> functions
- Hit the `+` button
- Try to add a function that makes use of external Python libraries. E.g, [this one](https://github.com/bgeneto/open-webui-cost-tracker/blob/bfa7b8e3914b585615a10d109384774814fddc58/cost_tracker_function.py).

### Expected behaviour

The user should be able to add custom functions without hassle/bugs. Ideally, there should be a mechanism in the `services.open-webui` config that allows you to add application-wide dependencies for functions to make use of -- or a self-explanatory `.override`able option in the package itself. Probably both.

### Screenshots

![Image](https://github.com/user-attachments/assets/f0a93493-0e9b-421e-83f3-45d8524a563d)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250626.a676066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/lkhb10pvlzgqjyl60cnidx7di35qhrya-i56fkj8igf4wdvm6dglcj3lzi2j1r7pq-source`

### Notify maintainers

@shivaraj-bh 
@drupol 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422030
