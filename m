From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apostrophe doesn't render LaTeX blocks in Preview
Date: Mon, 02 Sep 2024 09:18:43 +0000
Message-ID: <338968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338968
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apostrophe doesn't render LaTeX in Preview Mode, as expected. Instead of rendering maths equations (like `\frac{p}{q}`) as equations, it escape them while surrounding them with either parenthesis or square brackets.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Declare `pkgs.apostrophe` in `environment.systemPackages`
2. Open Apostrophe's tutorial
3. Open Preview Mode using CTRL+P
4. Navigate to the `Math` section
5. See the equations made in LaTeX escaped instead of rendered with Pandoc LaTeX

### Expected behavior
It should render the equations and any symbols written between `$` or `$$` with pandoc LaTeX, for example showing `\frac{p}{q}` as a fraction and not `\(\frac\{p\}\{q\}\)`

### Screenshots
In editing:
![image](https://github.com/user-attachments/assets/a6775aa4-0862-40ac-8d36-c26ce6ec9f04)

In preview:
![image](https://github.com/user-attachments/assets/4065d1ae-0628-433f-9c43-2ec3300ba8d6)

### Additional context
This behavior is reproducible on both Apostrophe 3.0 and 3.1. (ie. NixOS 24.05 and NixOS 24.11 (unstable)

I also tried installing alongside Apostrophe `pandoc` and `tex-live.scheme-full` and `tex-live.scheme-medium` to no avail.

### Notify maintainers

@aleksana
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338968
