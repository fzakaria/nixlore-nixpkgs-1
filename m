From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox GUI Crash
Date: Sat, 19 Oct 2024 02:26:15 +0000
Message-ID: <349678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349678
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon opening the system file selector, Firefox crashes.

I use KDE and want to pin firefox to the taskbar. If I pin a shortcut other than the wrapped firefox, KDE will treat it as a separate app and create a new icon. Directly opening the wrapped version either using KDE or the terminal will put firefox into the state where it can crash upon opening the file selector

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Firefox directly from the wrapped executable. I am using the terminal in this case. 
`$ /nix/store/x8ggv18v7w248881f7nci7inyfjg7w0v-firefox-132.0b5/bin/.firefox-wrapped`
2. Open the extensions page, click the settings wheel, then click install add-on from file.
3. Observe crash

### Expected behavior
No crash

### Additional context
I understand that this problem occurs when firefox isn't launched with the correct environment variables because it isn't launched through the wrapper. If it is possible to make KDE group the wrapper and the wrapped versions on the taskbar, that would fix this issue. Right now, if I want to not experience a crash, I have two icons on my taskbar (one with the wrapped firefox and one with the unwrapped firefox post launch).
![image](https://github.com/user-attachments/assets/29a85037-9589-4bc9-b211-a1d0db0a6e58)

### Notify maintainers

@linsui

Since this is also partially a KDE issue
@K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.14, NixOS, 24.11 (Vicuna), 24.11.20241013.d4f247e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/mh44x1mn53d0cgzlq89xl78aciwxrhpv-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349678
