From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox Developer Edition has the wrong WM_CLASS when started via the CLI
Date: Wed, 24 Jul 2024 19:22:46 +0000
Message-ID: <329722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329722
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox Developper Edition has the wrong WM_CLASS when started via the CLI

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `firefox-devedition`.
2. Observe that the WM_CLASS is `firefox` instead of `firefox-devedition`.

### Expected behavior
The WM_CLASS should be set to what is passed as `wmClass` in `wrapFirefox`. This is what happens when Firefox is launched from the `.desktop` file, but not when ran via the CLI.

### Screenshots
This can notably result in the Firefox Developer Edition icon missing from programs such as waybar.

### Additional context
The fix should be as simple as adding `--add-flags "--name ${wmClass}"` to line 327 in `pkgs/applications/networking/browsers/firefox/wrapper.nix`.

### Notify maintainers
@jopejoe1 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240721.68c9ed8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/afawjm6nv8m5aagkcqxlxgrr5qpyh6cm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329722
