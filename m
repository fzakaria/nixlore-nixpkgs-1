From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [changedetection-io] bad default environment variables setting HIDE_REFERER=true
Date: Sun, 18 Aug 2024 08:29:34 +0000
Message-ID: <335542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335542
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Bad Request
The referrer header is missing.
```
[Related issue](https://github.com/dgtlmoon/changedetection.io/issues/1491)
[Related discussion](https://github.com/dgtlmoon/changedetection.io/discussions/1255)
[Related code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/changedetection-io.nix#L141)

### Steps To Reproduce
```nix
  services.changedetection-io = {
    enable = true;
    port = 5000;
    listenAddress = "localhost";
    baseURL = "https://xxx";
    behindProxy = true;
  };
```
Steps to reproduce the behavior:
1. deploy changedetection-io using NixOS via above configuration (or anything similar)
2. use a nginx as reverse proxy
3. visit `/settings#notifications` and client `SAVE` bottom bellow.
4. confirm the error message is displayed

### Expected behavior

The `SAVE` action process successfully.

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"x86_64-linux"`
- host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240706.5041afc`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.23.1`
- nixpkgs: `/nix/store/xh78jcd1jy5kx3pvjf4jdyvwl731w47z-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335542
