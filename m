From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maestral looses configuration after every logout
Date: Tue, 30 Apr 2024 03:57:31 +0000
Message-ID: <307898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307898
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Maestral (a Dropbox replacement) loses its link to Dropbox every time I login, requiring me to reconfigure it. Despite saving the correct configuration in `~/.config/maestral/maestral.ini`, Maestral seems to have issues with storing its credentials in KeepassX (used as a secret service agent).

### Steps To Reproduce
Steps to reproduce the behavior:

1. Login to my KDE desktop.
2. Start Maestral.
3. Observe that Maestral has lost its link to Dropbox.
4. Check `~/.config/maestral/maestral.ini` to verify that the configuration is correct.
5. Attempt to reconfigure Maestral, including selecting the correct folder.

### Expected behavior
Maestral should retain its link to Dropbox and remember its configuration between logins.

### Screenshots
No screenshots are applicable in this case.

### Additional context
I use KeepassX as my secret service agent, which works correctly with other applications. However, it seems that Maestral tries to store its credentials in KeepassX but then immediately deletes them or fails to store them correctly. Using KDE Wallet as a secret service agent instead of KeepassX resolves the issue.

### Notify maintainers
@peterhoeg  @SFrijters 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240421.a5e4bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307898
