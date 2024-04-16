From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Nautilus not recognizing hardware keys for SFTP.
Date: Tue, 16 Apr 2024 22:04:27 +0000
Message-ID: <304647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304647
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I utilize a Yubikey 5 to connect ssh and sftp. While I am able to connect via command line, nautilus gives me "permission denied" errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Nautilus.
2. Try to connect to sftp://ip
3. Get a permission error.

### Expected behavior
Nautilus uses gnupg agent's ssh support.

### Additional context
I use this for Yubikey ssh support:
```nix
services.udev.packages = [ pkgs.yubikey-personalization ];

programs.gnupg.agent = {
	enable = true;
	enableSSHSupport = true;
};
```
Possible related [Stackoverflow question](https://unix.stackexchange.com/questions/616372/how-to-start-gnupg-ssh-agent-for-gvfs) and [Debian discussion with a fix](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=855868)

Also I am using Sway, not Gnome.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240319.b06025f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304647
