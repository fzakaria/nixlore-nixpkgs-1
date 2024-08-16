From: "dalz" <dalz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urlwatch missing beautifulsoup dependency
Date: Fri, 16 Aug 2024 19:07:33 +0000
Message-ID: <335187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335187
X-GitHub-Login: dalz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

urlwatch has the built-in filter `beautify` that requires beautifulsoup4, which is not included in the package dependencies. Trying to use `beautify` leads to an exception being raised (`ImportError: Please install BeautifulSoup`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. add a job to `urls.yaml` like the following:
```yaml
kind: url
name: example
url: https://wikipedia.org
filter:
- beautify
```
2. observe the exception being thrown.

### Expected behavior

urlwatch finds the beautifulsoup library and doesn't throw any exception.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

The following overlay fixes the issue:

```nix
  nixpkgs.overlays = [(final: prev: {
    urlwatch = prev.urlwatch.overrideAttrs (old: {
      propagatedBuildInputs = old.propagatedBuildInputs
                              ++ [ prev.python3Packages.beautifulsoup4 ];
    });
  })];
```

### Notify maintainers

@kmein @tv

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.11 (Vicuna), 24.11pre664135.5e0ca22929f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335187
