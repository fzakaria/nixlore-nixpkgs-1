From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: rendering on Asahi Linux broken with `nixpkgs` version but works with `AppImage`
Date: Thu, 06 Feb 2025 18:49:25 +0000
Message-ID: <379886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379886
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Whenever I run obsidian (version 1.8.4) on my Macbook Air M2 with Asahi Linux, it works for about 30 seconds before the rendering stops working as [shown here](https://www.waltmckelvie.com/files/obsidian-graphics.mp4). I get repeated error message:
```
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:92905)
    at _._sendInternal (node:electron/js2c/browser_init:2:76192)
    at node:electron/js2c/browser_init:2:105448
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:105195)
    at _.executeJavaScript (node:electron/js2c/browser_init:2:77154)
```
The people in the Asahi Element channel suggested that this may be due to [this regression](https://issues.chromium.org/issues/378017037) in upstream Chromium. However, when I went to report this to Obsidian, I found that I could not reproduce when using Obsidian's [officially supported AppImage](https://github.com/obsidianmd/obsidian-releases/releases/download/v1.8.4/Obsidian-1.8.4-arm64.AppImage), which makes me suspect that this might in part be a packaging issue.

### Steps to reproduce

On a Macbook Air M2 with the unstable branch, run
```
nix-shell -p obsidian --command obsidian
```
and wait 1 minute---rendering will break. In contrast, run
```
wget https://github.com/obsidianmd/obsidian-releases/releases/download/v1.8.4/Obsidian-1.8.4-arm64.AppImage -P /tmp && nix-shell -p appimage-run --command "appimage-run /tmp/Obsidian-1.8.4-arm64.AppImage"
```
and wait 1 minute---rendering will still work.

### Expected behaviour

I would expect either both to fail or both to work depending on if upstream were broken.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: i686-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/waltmck/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/waltmck/.nix-profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/waltmck/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qfq1kj1mcgswgsk9yqi0nrfccgyvrvll-lix-2.91.1/share`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`

### Notify maintainers

@AtilaSaraiva @ConradMearns @zaninime @qbit @kashw2 @w-lfchen

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379886
