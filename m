From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyter NixOS module generates invalid user
Date: Tue, 15 Oct 2024 21:33:58 +0000
Message-ID: <348892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348892
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting `services.jupyter.enable = true`, the jupyter module generates a `systemUser` without a `group` set, this triggers an assertion and fails the build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.jupyter.enable = true`
2. Build NixOS configuration
3. Confirm that this error is generated:

```
       error:
       Failed assertions:
       - users.users.jupyter.group is unset. This used to default to
       nogroup, but this is unsafe. For example you can create a group
       for this user with:
       users.users.jupyter.group = "jupyter";
       users.groups.jupyter = {};
```

### Expected behavior
`services.jupyter` should create a valid user by default

### Additional context
It affects both [unstable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/development/jupyter/default.nix) and [24.05](https://github.com/NixOS/nixpkgs/blob/c0b1da36f7c34a7146501f684e9ebdf15d2bebf8/nixos/modules/services/development/jupyter/default.nix#L189-L197).

### Notify maintainers

@aborsu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

**Not applicable**

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348892
