From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oterm: crash when creating new chat with `TypeError: OptionList.add_option() got an unexpected keyword argument 'item'`
Date: Mon, 24 Mar 2025 11:03:39 +0000
Message-ID: <392681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392681
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

oterm (0.9.1) crashes when creating a new chat tab. The bug did not appear with a new version of oterm.

### Steps to reproduce

ctrl+n

### Expected behaviour

Do not crash

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/shw33c5sik07jki7ma39l4cbqdyv0ghq-oterm-0.9.1/lib/python3.12/site-packages/oterm/app/chat_edit.py:133 in on_mount               │
│                                                                                                                                           │
│   130 │   │   option_list = self.query_one("#model-select", OptionList)                                                                   │
│   131 │   │   option_list.clear_options()                                                                                                 │
│   132 │   │   for model in models:                                                                                                        │
│ ❱ 133 │   │   │   option_list.add_option(item=self.model_option(model))                                                                   │
│   134 │   │   option_list.highlighted = self.last_highlighted_index                                                                       │
│   135 │   │   if self.model_name and self.tag:                                                                                            │
│   136 │   │   │   self.select_model(f"{self.model_name}:{self.tag}")
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@gaelj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392681
