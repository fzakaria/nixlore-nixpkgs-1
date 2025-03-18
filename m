From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: illegal instruction crash when trying to screen share on wayland+pipewire system
Date: Tue, 18 Mar 2025 14:35:43 +0000
Message-ID: <390975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390975
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to screen share on Wayland leads to illegal instruction inside Chromium binary.

Illegal instruction occurs in `0x000000010a131dd5 in webrtc::SharedScreenCastStreamPrivate::StartScreenCastStream(unsigned int, int, unsigned int, unsigned int, bool, webrtc::DesktopCapturer::Callback*) ()`.

Disassembly:
```
(gdb) x/i $pc
=> 0x10a131dd5 <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+805>:	ud1    0x2(%eax),%eax
(gdb) disassemble $pc-10, $pc+10
Dump of assembler code from 0x10a131dcb to 0x10a131ddf:
   0x000000010a131dcb <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+795>:	shlb   $0x83,0x48(%rcx,%riz,2)
   0x000000010a131dd0 <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+800>:	js     0x10a131dda <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+810>
   0x000000010a131dd2 <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+802>:	add    %dh,0x67(%rdx,%rbx,2)
   0x000000010a131dd6 <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+806>:	ud1    0x2(%rax),%eax
   0x000000010a131dda <_ZN6webrtc29SharedScreenCastStreamPrivate21StartScreenCastStreamEjijjbPNS_15DesktopCapturer8CallbackE+810>:	movq   $0x0,(%rsp)
```
### Steps to reproduce

1. `chromium --user-data-dir=/tmp/chromium-screen-share-crash 'https://mozilla.github.io/webrtc-landing/gum_test.html'`
2. click share screen
3. select target using portal ui
4. expect crash

### Expected behaviour

Screen sharing works

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

- Arch Linux forum post: https://bbs.archlinux.org/viewtopic.php?id=304158
- Can be reproduced on both `chromium` and `ungoogled-chromium`
- Happens only on `x86_64-linux`. Works fine on `aarch64-linux`.
- `google-chrome` doesn't crash.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17-hardened1, NixOS, 25.05 (Warbler), 25.05.20250314.bd9298a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250316-29732f1`

### Notify maintainers

@networkException @emilylange

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390975
