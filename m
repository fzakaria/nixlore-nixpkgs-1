From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPTSD: Option "services.iptsd.config.Touch" is called "Touchscreen" in v3
Date: Mon, 23 Sep 2024 16:52:34 +0000
Message-ID: <344002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344002
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The option `services.iptsd.config.Touch` declared [here](https://github.com/NixOS/nixpkgs/blob/9357f4f23713673f310988025d9dc261c20e70c6/nixos/modules/services/hardware/iptsd.nix#L21) is invalid in IPTSD v3, because it has been renamed `Touchscreen` to differentiate it from `Touchpad`. It does not have any effect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add to configuration
```nix
services.iptsd = {
  enable = true;
  config.Touch = {
    DisableOnStylus = true;
    DisableOnPalm = true;
  };
};
```
2. Observe that neither option is effective.

### Expected behavior
I expected the options to work as documented.

### Additional context
You can find the relevant commit in IPTSD [here](https://github.com/linux-surface/iptsd/commit/a82807ae4d94714cb95a2ef1f4ed6893107fefa6) or consult the sample configuration file that is linked in the docstring for `services.iptsd.config` to confirm.

I would suggest that that link is updated to a permalink pointing to the version that is built by the nix package, instead of pointing to the latest.

Further, I would suggest that all options in `services.iptsd.config` be removed, due to the following reasons:
- There are far more options than currently documented
- The fact that some of them are, while others aren't, can potentially be confusing
- As one can see here, they are subject to change
- Other packages that implement a subset of available options similar to this follow a pattern where you can find those options in the "root" of the module options, e.g. `services.*`, and additionally have an attribute set option called `extraConfig` or similar that is empty by default

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/hiasfhl8f5yy88hcfbr3s8s4bm63wsjw-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344002
