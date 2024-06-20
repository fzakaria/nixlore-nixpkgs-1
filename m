From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install just Symbols Only Nerd Font
Date: Thu, 20 Jun 2024 14:16:48 +0000
Message-ID: <321263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321263
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the nerdfonts packages allows it's fonts attribute to be overriden so that you can only install some fonts patches with the Nerd Font symbols, not all patched fonts. However, you cannot just install the Symbols Only Nerd Font because installing nerdfonts will install all patched nerdfonts (and presumably also the Symbols Only Nerd Font which i can't test because it keeps running out of memory trying to build the whole nerdfonts package) and installing `(nerdfonts.override { fonts = [ ]; })` will also install the whole thing.

### Expected behavior
`(nerdfonts.override { fonts = [ "Symbols Only" ]; })` builds.

### Notify maintainers

@doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240616.b60ebf5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5w7nhyvrgsa81h0kyifmbl6j97hvlzh5-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321263
