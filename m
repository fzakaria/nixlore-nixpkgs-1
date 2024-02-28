From: "legalgig" <legalgig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netbird service doesn't work on MacOS and Linux OSes (i.e. Ubuntu)
Date: Wed, 28 Feb 2024 15:43:05 +0000
Message-ID: <292106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292106
X-GitHub-Login: legalgig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nixpkg for netbird client replaces socket path which breaks compatibility with MacOS and Linux OSes (i.e. Ubuntu)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install netbird client
2. Execute `netbird service install`
3. Execute `netbird service start`
4. Check service status (i.e. `systemctl status netbird`) - netbird daemon should fail to start with `Error: failed to listen daemon interface: listen unix /var/run/netbird/sock: bind: no such file or directory`
5. Create netbird directory `mkdir /var/run/netbird`
6. Execute `netbird service restart`
7. Now service starts as it should

### Expected behavior
Netbird service should start without creating netbird directory after every reboot

### Screenshots
/

### Additional context
/

### Notify maintainers
@misuzu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~]$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.20.1, channels(root): "nixpkgs", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292106
