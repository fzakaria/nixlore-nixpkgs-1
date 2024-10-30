From: "pwall2222" <pwall2222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: adb debugging in the browser is broken
Date: Wed, 30 Oct 2024 16:52:59 +0000
Message-ID: <352417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352417
X-GitHub-Login: pwall2222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox `about:debbuging` for debugging android devices using `adb` is broken, since Firefox tries to install an [xpi](https://ftp.mozilla.org/pub/labs/devtools/adb-extension/linux64/), that contains dynamically linked, modified version of adb. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Firefox (preferably from the command line, to see errors)
2. Go to `about:debbuging`
3. Click `Enable USB Devices`
4. (Optionally) Plug-in an Android device with `USB Debugging` enabled
5. Error printed on TTY

### Expected behavior
`adb` getting executed properly.

### Additional context
The `adb` "extension" get's extracted to `Local Directory` of a profile, `$HOME/.cache/mozilla/firefox/$PROFILE`
In `firefox-unwrapped` the side panel `USB enabled` never turns into a check, but in `firefox-bin` it does. Neither of them work though.

### Notify maintainers

@lovesegfault 
@mweinelt 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.6043.64b80bfb316b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352417
