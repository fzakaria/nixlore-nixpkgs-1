From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Thu, 15 Feb 2024 22:24:39 +0000
Message-ID: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Due to Caddy having wacky defaults for its configuration dirs (using xdg dirs for a system service), the service puts its state in hidden directories that are oddly structured.

https://caddyserver.com/docs/conventions#data-directory

The fix here is probably to set `XDG_DATA_HOME` to `/var/lib/caddy`. And, undocumentedly, probably `XDG_CONFIG_HOME` as well.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.caddy.enable = true;`
2. Run caddy.
3. `ls -l /var/lib/caddy`
4. ??? where is anything. it's hidden?

### Expected behavior
Caddy should not store things in wacky hidden directories.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

pkgs.caddy maintainers:
@Br1ght0ne @emilylange @techknowlogick
nixos module maintainers: not listed! another bug

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
 - multi-user?: `yes`
 - sandbox: `yes`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289153
