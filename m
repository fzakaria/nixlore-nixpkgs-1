From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ebusd service sets all logs to `notice`-level
Date: Wed, 28 Feb 2024 18:26:34 +0000
Message-ID: <292131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292131
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`ebusd` logging config doesn't seem to be applied to the invocation of `ebusd`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following [log config for ebusd](https://mynixos.com/options/services.ebusd.logs):
```nix
services.ebusd = {
  logs = {
    main = "notice";
    network = "notice";

    bus = "error";
    other = "error";
    update = "error";
  };
};
```
2. Start `ebusd.service`
3. Observe `bus` info-level logs coming through (despite the `bus = "error"` config)

### Expected behavior

No `bus` info-level logs appear in the service log, config is applied.

### Additional context

I suspect the final [`all` argument](https://mynixos.com/nixpkgs/option/services.ebusd.logs.all) is overriding all previous log configs, going off how [`all` is parsed as `lf_COUNT`](https://github.com/john30/ebusd/blob/d6ea68db9424a71febdd8bccd6f940f6f090f576/src/lib/utils/log.cpp#L101) and this appears to then [set all log levels](https://github.com/john30/ebusd/blob/d6ea68db9424a71febdd8bccd6f940f6f090f576/src/lib/utils/log.cpp#L138).

### Notify maintainers

@nathan-gs 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.46, NixOS, 24.05 (Uakari), 24.05pre588267.73de017ef2d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292131
