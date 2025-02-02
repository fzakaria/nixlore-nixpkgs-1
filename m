From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: pytradfri overlay accidentally marked as broken
Date: Sun, 02 Feb 2025 14:22:40 +0000
Message-ID: <378834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378834
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `home-assistant` package includes an overlay for `pytradfri` and fixes it to a specific version

https://github.com/NixOS/nixpkgs/blob/61ca2a56b23a6de2fa33fa0838f42688e52e5b3c/pkgs/servers/home-assistant/default.nix#L217-L225

However, the overlay does _not_ override `meta` and currently leads to an error message that this package is marked as broken.
This is _incorrect_ since the current `nixpkgs.python.pytradfri` package is marked as broken (due to being pydantic >= 2):

https://github.com/NixOS/nixpkgs/blob/c0f8d90e52243f64044c72d665c7440cca046350/pkgs/development/python-modules/pytradfri/default.nix#L39-L46

but the implicit overlay of `home-assistant pytradfri` is fixed to a non-broken package and shouldn't be marked as such.

### Steps to reproduce

`services.home-assistant.extraComponents = ["tradfri"]`

Raises an error that `pytradfri` is marked as broken but it shouldn't be marked as broken

### Expected behaviour

Correct build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To fix the issue, the overlay

```nix
      pytradfri = super.pytradfri.overridePythonAttrs (oldAttrs: rec {
        version = "9.0.1";
        src = fetchFromGitHub {
          owner = "home-assistant-libs";
          repo = "pytradfri";
          rev = "refs/tags/${version}";
          hash = "sha256-xOdTzG0bF5p1QpkXv2btwrVugQRjSwdAj8bXcC0IoQg=";
        };
      });
```
should also overwrite meta as:

```nix
      pytradfri = super.pytradfri.overridePythonAttrs (oldAttrs: rec {
        version = "9.0.1";
        src = fetchFromGitHub {
          owner = "home-assistant-libs";
          repo = "pytradfri";
          rev = "refs/tags/${version}";
          hash = "sha256-xOdTzG0bF5p1QpkXv2btwrVugQRjSwdAj8bXcC0IoQg=";
        };
        meta = oldAttrs.meta // {broken = false;};
      });
```

However, the reason why I am not opening a PR in the first place is that I am not sure why it was even locked in the first place.
The underlying pedantic issue has been fixed upstream, though they haven't published a new release yet.
I am currently running a revision from master and haven't faced any issues yet (`rev = "c6bef6bedc0b5dcb360f84a3cb7c1e2016684d23";` to be precise). 

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250131.9189ac1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/afzapn9d41mhkpw475dcaxwrmcz5yr3m-source`

### Notify maintainers

@mweinelt, who seems to have created the overlay in the first place, AFAICT.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378834
