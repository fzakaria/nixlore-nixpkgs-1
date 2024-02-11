From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser qute-keepassxc doesn't work when launch from .desktop
Date: Sun, 11 Feb 2024 18:38:27 +0000
Message-ID: <288110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288110
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using an userscript called qute-keepassxc gpg throws an error code 2 when trying to get passwords when run from kde application mene with .desktop, but when run from the shell in terminal gpg work's with no issues.

### Expected behavior
gpg doesn't throw an error and the script works with no issues

### Additional context
home.nix
```nix
  home.packages = [
    ...
    pkgs.qutebrowser
    ...
  ];

  ...
 
  programs.gpg = {
     enable = true;
     homedir = "${config.xdg.dataHome}/gnupg";
   };

   ...

  services.gpg-agent = {
     enable = true;
     pinentryFlavor = "qt";
   };
```

Qutebrowser message error
```log
19:37:13 ERROR message message:error:63 Command '['gpg', '--decrypt', '/home/crony/.local/share/qutebrowser/keepassxc.key.gpg']' returned non-zero exit status 2.
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/288110
