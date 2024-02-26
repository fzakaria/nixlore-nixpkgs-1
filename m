From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: miniflux: Setting `CERT_DOMAIN` breaks stuff
Date: Mon, 26 Feb 2024 09:27:52 +0000
Message-ID: <291532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291532
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When the `CERT_DOMAIN` setting is set to any value, starting the Miniflux systemd service results in the following error:
```
Server failed to start: listen tcp :443: bind: permission denied
```
Unsetting the option makes things work (with TLS).

It appears that this setting should in fact not be used for automated deployments using Docker/Nix: <https://github.com/miniflux/v2/issues/834>

### Expected behavior
Setting `CERT_DOMAIN` is not possible, or I get a warning that `CERT_DOMAIN` is unnecessary and might break things.

### Notify maintainers

@rvolosatovs @benpye @emilylange

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291532
