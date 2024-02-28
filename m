From: "ThePinkUnicorn6" <ThePinkUnicorn6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FIDO2 fails on firefox
Date: Wed, 28 Feb 2024 18:36:16 +0000
Message-ID: <292134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292134
X-GitHub-Login: ThePinkUnicorn6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using a fido2 usb device firefox will fail to create a credential on the device, erroring with the following error.
`NotAllowedError: The request is not allowed by the user agent or the platform in the current context, possibly because the user denied permission.`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Plug usb key into computer, and check it is detected with lsusb.
2. Open firefox and go to [https://webauthn.bin.coffee/](https://webauthn.bin.coffee/)
3. Press create credential.
4. Enter your fido2 devices pin in the popup that appears
![image](https://github.com/NixOS/nixpkgs/assets/76398214/a218da2f-847d-426d-838f-a146a9dcc613)
5. Press the button on the key.
![image](https://github.com/NixOS/nixpkgs/assets/76398214/2a1bf6f5-3990-4c94-bf60-614fd331da0f)
6. See error in the box.
![image](https://github.com/NixOS/nixpkgs/assets/76398214/08e6f12c-bff1-4a24-8bc5-0ed70b6a760c)


### Expected behavior
When pressing the button on the device it should create the key on it.

### Additional context
The issue only occurs on Nix, when testing this from firefox on Windows and EndevourOS on the same computer it worked without issues, and when using a chromium based browser on nix it also works without issue. When booted into a NixOS live usb the issue still occurred. When using firefox nightly the issue still occurred.
Initially posted to https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1967699520
### Notify maintainers
@lovesegfault 
@mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8ckiaa7f3lzzb6mqvr32kavbmwf8s8fg-nix-info
copying path '/nix/store/8ckiaa7f3lzzb6mqvr32kavbmwf8s8fg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/292134
