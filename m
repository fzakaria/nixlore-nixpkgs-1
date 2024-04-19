From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oauth2_proxy: nginx extension module no longer forwards `X-User`
Date: Fri, 19 Apr 2024 08:36:52 +0000
Message-ID: <305266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305266
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

OAuth2 Proxy's Nginx plugin used to forward `X-User` and `X-Email` headers to downstream programs. This stopped working after I updated on unstable channel, which is potentially related to [#275541](https://github.com/NixOS/nixpkgs/pull/275541) or [#273234](https://github.com/NixOS/nixpkgs/pull/273234).

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set up OAuth2 Proxy + Nginx
2. Set up [Grafana with `auth.proxy`](https://grafana.com/docs/grafana/latest/setup-grafana/configure-security/configure-authentication/auth-proxy/) of header name `X-User`.
3. Grafana does not recognize the session

More simply:
1. Set up OAuth2 Proxy + Nginx
2. Use [httpbin.org](https://httpbin.org) or something similar
3. Inspect the headers — `X-User` and `X-Email` used to be present, but not anymore

### Expected behavior

`X-User` and `X-Email` are passed to downstream servers under Nginx.

### Additional details

- I have `services.oauth2_proxy.extraConfig.set-xauthrequest = true;`
- I went on upgrade of nixpkgs unstable from sometime late January to a few hours ago, which is what led me to the two PRs mentioned above.

### Notify maintainers

cc @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.10, NixOS, 24.05 (Uakari), 24.05pre613616.bc279bbacf1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305266
