From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing GNOME extension's settings logs me out
Date: Fri, 01 Nov 2024 16:38:42 +0000
Message-ID: <352917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352917
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `sticky-notes-integration` GNOME extension, has a preference named "Indicator Position" that setting it on the "Left" causes my user to be logged out and it takes a quite long time to see the desktop environment after logging back in. Besides, the indicator often moves to the right area again!

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install Sticky Notes along side with its GNOME shell integration via Home-Manager:

    ```nix
    { ... }:

    {
      home.packages = with pkgs; [
        sticky-notes
        gnomeExtensions.sticky-notes-integration
      ];
    }
    ```

2. Enable the extension.
3. Open the extension's settings/preferences.
4. Navigate to the "Indicator" tab.
5. Change the "Indicator Position" to "Left".

### Expected behavior

Changing the respective setting shouldn't cause my user to get logged out or the services to get restarted. And the tray icon should be always displayed on the selected position on the top bar.

### Notify maintainers

@honnip @joaocandre

### Metadata

```bash
[user@host:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/jsy7c2d1alj2gkxj36h794kk43d5601l-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352917
