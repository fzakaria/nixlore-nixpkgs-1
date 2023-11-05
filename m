From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc bump causes reproducible buffer overflow in privoxy with minimal socks4 config
Date: Sun, 05 Nov 2023 13:29:32 +0000
Message-ID: <265654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265654
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Even with a minimal one-line config, privoxy runs into a buffer overflow on trying to serve a request. This only happens when privoxy is instructed to use a socks4 or socks4a upstream proxy, not with socks5 or socks5t. This is on current nixpkgs-unstable.

I confirmed that this bug does not occur with the old commit 2f4ea5fab6dda0199cb5e65d85b5af2eed4de14d of nixpkgs, the last time our privoxy build was touched (version-bumped). So the version bump of privoxy it not at fault.
```
$ nix-shell -p privoxy --run "privoxy --no-daemon <(echo 'forward-socks4 / 127.0.0.1:9050 .')"
2023-11-05 14:05:09.531 7fef77483740 Info: Privoxy version 3.0.34
2023-11-05 14:05:09.531 7fef77483740 Info: Program name: privoxy
*** buffer overflow detected ***: terminated
/tmp/nix-shell-320481-0/rc: line 3: 321835 Aborted                 (core dumped) privoxy --no-daemon <(echo 'forward-socks4 / 127.0.0.1:9050 .')
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p privoxy --run "privoxy --no-daemon <(echo 'forward-socks4 / 127.0.0.1:9050 .')"` in the background (even if you don't have a socks proxy listening on `127.0.0.1:9050`)
2. Run `http_proxy=http://localhost:8118 curl http://google.com/`
3. Observe that the privoxy process aborts

### Expected behavior
Privoxy should not segfault, instead it should properly serve the request (or display an error in case upstream proxy servers were not reachable).

### Notify maintainers
No maintainers listed.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265654
