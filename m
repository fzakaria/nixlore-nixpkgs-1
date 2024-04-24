From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome 124.0.6367.60 broke Wayland backend
Date: Wed, 24 Apr 2024 07:48:40 +0000
Message-ID: <306471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306471
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Chrome Wayland backend is broken. Chrome doesn't show a window anymore when `--ozone-platform-hint=wayland`.

I only have two AMD systems (Zen 2 / Zen 4) with integrated graphics to test this on. Both show this behavior.

Bisecting shows this as the first bad commit (277efb0104e2f6916e12d0a05b035443a1985a5b):
```
277efb0104e2f6916e12d0a05b035443a1985a5b is the first bad commit
commit 277efb0104e2f6916e12d0a05b035443a1985a5b
Author: emilylange <git@emilylange.de>
Date:   Wed Apr 17 13:16:27 2024 +0200

    chromium: 123.0.6312.122 -> 124.0.6367.60
    
    https://chromereleases.googleblog.com/2024/04/stable-channel-update-for-desktop_16.html
    
    This update includes 23 security fixes.
    
    CVEs:
    CVE-2024-3832 CVE-2024-3833 CVE-2024-3914 CVE-2024-3834 CVE-2024-3837
    CVE-2024-3838 CVE-2024-3839 CVE-2024-3840 CVE-2024-3841 CVE-2024-3843
    CVE-2024-3844 CVE-2024-3845 CVE-2024-3846 CVE-2024-3847
    
    (cherry picked from commit 2dd80cf5d28282854550e6eaa4517daa672f24b5)

 .../networking/browsers/chromium/upstream-info.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

```
### Steps To Reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#google-chrome -- --ozone-platform-hint=wayland`

### Expected behavior

The Wayland backend works.

### Notify maintainers

@networkException @emilylange

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 23.11 (Tapir), 23.11.20240421.a5e4bbc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306471
