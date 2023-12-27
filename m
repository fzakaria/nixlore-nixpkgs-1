From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [BUG] yubikey-touch-detector : no notifications in gnome
Date: Wed, 27 Dec 2023 14:26:12 +0000
Message-ID: <277119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277119
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`yubikey-touch-detector` enabled via `programs.yubikey-touch-detector.enable = true;` does not show any notifications in gnome
Related issue upstream: https://github.com/maximbaz/yubikey-touch-detector/issues/48

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable service via
 ```
  programs.yubikey-touch-detector.enable = true;
  systemd.user.services.yubikey-touch-detector = 
   {
      environment = {
          YUBIKEY_TOUCH_DETECTOR_VERBOSE="true";
          YUBIKEY_TOUCH_DETECTOR_LIBNOTIFY="true";
          YUBIKEY_TOUCH_DETECTOR_STDOUT="true";
      };
   };
```
2. Try to access yubikey with touch policy enabled
3. Observe no notifications nor any logs via `systemctl --user status  yubikey-touch-detector`


### Expected behavior
Notification is shown when a touch is required.

### Screenshots

[1] ![image](https://github.com/maximbaz/yubikey-touch-detector/assets/6060545/a04d8dd2-3720-41a5-956d-16b7290dbebd)
[2] ![image](https://github.com/maximbaz/yubikey-touch-detector/assets/6060545/b4b702c5-76a9-4820-9d1f-68deaf18651a)



### Additional context

I do see the notification If I run the binary manually, with `-v -no-socket` in parallel to the service [1], but not if I add the same flags to the service environment variables, or run the binary without the service [2].

### Notify maintainers

@tomfitzhenry


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231225.5226b27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277119
