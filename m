From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proxychains-ng: `proxies` settings is ignored
Date: Wed, 11 Jun 2025 16:19:58 +0000
Message-ID: <415887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415887
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When you enable `programs.proxychains` and set `package = pkgs.proxychains-ng`, the NixOS module still installs the default nginx config (pointing at 127.0.0.1:9050) and completely ignores your `proxies = { … }` block. This works fine if you select `pkgs.proxychains`, but not with the NG fork.

Actual behavior

- If `package = pkgs.proxychains`, everything works and `/etc/proxychains.conf` reflects your settings.

- If `package = pkgs.proxychains-ng`, the module ignores your proxies block and installs the upstream default config instead.

Root cause
The module’s `mkProxychainsConfig` helper is only wired up for the original `proxychains` package. The NG fork ships its own config in the Nix store, which the module simply installs unchanged.

Possible fixes

- Extend the NixOS proxychains module to detect `proxychains-ng` and still run `mkProxychainsConfig` instead of installing the upstream default.

- Or drop the upstream config in the `proxychains-ng` derivation and rely exclusively on the module to render it.

### Steps to reproduce

1. In NixOS configuration file add:
```nix
programs.proxychains = {
  enable = true;
  package = pkgs.proxychains-ng;
  chain.type = "strict";
  proxies = {
    myproxy = {
      enable = true;
      type = "socks5";
      host = "127.0.0.1";
      port = 1080;
    };
  };
};
```
2. Rebuild (`sudo nixos-rebuild switch`).
3. Run a wrapped command: `proxychains4 curl example.com`
4. Observe the log:
```console
[proxychains] config file found: /nix/store/zrpq8r3qrv8qazzcfx4pv12gnnflyjwj-proxychains-ng-4.17/etc/proxychains.conf
[proxychains] preloading /nix/store/zrpq8r3qrv8qazzcfx4pv12gnnflyjwj-proxychains-ng-4.17/lib/libproxychains4.so
[proxychains] DLL init: proxychains-ng 4.17
[proxychains] Strict chain  ...  127.0.0.1:9050  ...  timeout
curl: (7) Failed to connect to example.com port 80 after 1 ms: Could not connect to server
```
5. Inspect `/etc/proxychains.conf` and see that your `socks5 127.0.0.1 1080` line is missing.

### Expected behaviour

The generated `/etc/proxychains.conf` should include the proxy list entries from the module’s `proxies = { … }` block, regardless of whether `package = pkgs.proxychains` or `pkgs.proxychains-ng` is selected.

### Screenshots

_No response_

### Relevant log output

```console
[proxychains] config file found: /nix/store/zrpq8r3qrv8qazzcfx4pv12gnnflyjwj-proxychains-ng-4.17/etc/proxychains.conf
[proxychains] preloading /nix/store/zrpq8r3qrv8qazzcfx4pv12gnnflyjwj-proxychains-ng-4.17/lib/libproxychains4.so
[proxychains] DLL init: proxychains-ng 4.17
[proxychains] Strict chain  ...  127.0.0.1:9050  ...  timeout
curl: (7) Failed to connect to example.com port 80 after 1 ms: Could not connect to server
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

### Notify maintainers

@ZenithalHourlyRate 
@usertam 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415887
