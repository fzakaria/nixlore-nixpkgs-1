From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: high CPU usage when not connected to internet
Date: Thu, 19 Jun 2025 20:39:08 +0000
Message-ID: <418259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418259
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When starting `telegram-desktop` without an internet connection, it spins endlessly on 2-3 threads. On my laptop this by itself draws 10 watts of power (cutting battery life in 1/2 to 1/3)
![Image](https://github.com/user-attachments/assets/49206423-1c08-4e0f-9e2d-acc6356fc588)

### Steps to reproduce

1. Disable animations:
![Image](https://github.com/user-attachments/assets/a2691d84-6f0d-44ee-be9f-75380ce15b0c)

2. Disconnect from the internet

3. Start Telegram


### Expected behaviour

According to [the closed issue](https://github.com/telegramdesktop/tdesktop/issues/8068), disabling animations should prevent the problem from occurring (they also mention that surface suspension support should mitigate it if the window is kept in the background, but the issue seems to persist even if the window is started in the background).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I would ordinarily report an issue on the `telegramdesktop` bug tracker, but they explicitly do not accept bug reports from Telegram versions packaged by distros. I would just reproduce using an official build, except that I am on a 16K aarch64 system which is [unsupported](https://github.com/telegramdesktop/tdesktop/issues/27698) without patches to their build flags for jemalloc. I'm hoping that someone here who has access to an `x86_64-linux` system can reproduce and report upstream.

### System metadata

fetching path input 'path:/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source'
 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: i686-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/waltmck/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/waltmck/.nix-profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/waltmck/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g9clkwljsncp6fadzc105ay78b7l6mg2-lix-2.91.1/share`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418259
