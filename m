From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban: `systemd.services.fail2ban.restartTriggers` should include actions and filters
Date: Tue, 13 Feb 2024 02:25:16 +0000
Message-ID: <288436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288436
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`fail2ban` service won't restart on filter/action changes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new action
    ```nix
    environment.etc."fail2ban/action.d/ntfy.local".text = ''
      [Definition]
      actionban = cur -d "<jail>: <ip>" ntfy.sh/channel
      norestored = true
    '';
    ```
3. *errors in `journalctl -f`*
4. Fix typo: `cur` -> `curl`
5. Rebuild system: `sudo nixos-rebuild switch ...`
6. Errors remain
7. Restart the service manually: `sudo systemctl restart fail2ban`
8. Everything works

### Expected behavior

`systemd.services.fail2ban.restartTriggers` should include files from `action.d` and `filter.d` fail2ban directories

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@eelcovisser @lovek323

### Metadata

- Nixpkgs: `unstable`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240210.d934204`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288436
