From: "Jademalo" <Jademalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ReGreet module - Double settings definition and malformed toml
Date: Fri, 16 Aug 2024 11:03:52 +0000
Message-ID: <335082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335082
X-GitHub-Login: Jademalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As of https://github.com/NixOS/nixpkgs/pull/328130, the `regreet.toml` configuration file is both malformed and has multiple issues with `settings` being double defined.

The following section is always added to the top of the .toml file, instead of modifying the entries under the correct headers;
```nix
    programs.regreet.settings = {
      cursor_theme_name = cfg.cursorTheme.name;
      font_name = "${cfg.font.name} ${toString cfg.font.size}";
      icon_theme_name = cfg.iconTheme.name;
      theme_name = cfg.theme.name;
    };
```
Since they aren't under the correct headers, none of those options actually work. The only way to actually configure those parameters is by modifying the `settings` option directly.

The other issue is that if you instead use a file path for `settings`, the system will fail to build due to it saying settings is double defined. The only way around this at present is to `mkForce` the file path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `programs.regreet`
2. Define parameters with `programs.regreet.theme.name`, `programs.regreet.iconTheme.name`, `programs.regreet.font.name` or `programs.regreet.font.size`.
3. Rebuild, and none of those options will have taken effect with regreet.

Alternatively
1. Enable `programs.regreet`
2. Define `programs.regreet.settings` with a path to a `regreet.toml` file
3. Rebuild, and see an error about a double definition.

### Expected behavior
I would expect those options to be put under their correct headers in the `regreet.toml`, and for them not to take effect when using a filepath to define a specific `regreet.toml` file.

### Notify maintainers

@Enzime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240811.a58bc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/h60m1fwahjd2mv6gsg77ji3vb4gpj4dk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335082
