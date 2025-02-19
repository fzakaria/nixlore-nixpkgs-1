From: "347Online" <347Online@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdformat: withPlugins util includes only first plugin
Date: Wed, 19 Feb 2025 05:45:39 +0000
Message-ID: <383252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383252
X-GitHub-Login: 347Online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Adding mdformat to home.packages using mdformat.withPlugins only includes the first plugin supplied, all subsequent plugins are ignored.

This can be observed by calling `mdformat --help` which will list all installed plugins.

### Steps to reproduce

Add mdformat.with plugins to a package set e.g. environment.systemPackages on NixOS or nix-darwin, or home.packages in home-manager
ex.
```nix
home.packages = [
  (pkgs.mdformat.withPlugins (
    ps: with ps; [
      mdformat-frontmatter
      mdformat-toc
      mdformat-tables
      mdformat-footnote
    ]
  ))
];
```

In a shell, run `mdformat --help`

Observe that mdformat-toc, mdformat-tables, and mdformat-footnote are not installed

### Expected behaviour

All supplied plugins are installed

### Screenshots

![Image](https://github.com/user-attachments/assets/9fd40091-35c5-422e-bc74-0ca694afaceb)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250127.88a55df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/vg3rs6imxilxn66gf6vb8m98d7ib35f8-source`

### Notify maintainers

@aldoborrero @fabaff 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383252
