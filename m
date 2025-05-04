From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: Invisible window on GNOME Wayland
Date: Sun, 04 May 2025 17:19:44 +0000
Message-ID: <404160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404160
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After some recent update, when I launch VSCode, I g an invisible window.

### Steps to reproduce

Make sure you're running Wayland and run:

```bash
env NIXOS_OZONE_WL=1 code
```

[I have that environment variable set](https://gitlab.com/moduon/islands/-/blob/4133eddf8bec441d731bcd8a38f22b9245a5f617/modules/nixos/role-functional/default.nix#L170) just like [explained in the Wiki](https://wiki.nixos.org/wiki/Wayland#Electron_and_Chromium).



### Expected behaviour

VSCode should display

### Screenshots


![Image](https://github.com/user-attachments/assets/0425cea9-aa23-45de-b8f1-34d465a24ea9)

### Relevant log output

```console
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
```

### Additional context

My system flake is `gitlab:moduon/islands/4133eddf8bec441d731bcd8a38f22b9245a5f617#iceland`.

Trying to follow advice from https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-1836351008, I removed the environment variable. That makes Code work, but it doesn't make me confident if that will break my other Electron apps.

Trying to follow advice from https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-1934829672 and changing the above command to this one also opens the same invisible window, although doesn't print those logs:

```bash
env ELECTRON_OZONE_PLATFORM_HINT=auto code
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3-zen1, NixOS, 24.11 (Vicuna), 24.11.20250430.3e362ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/zvcm4381s5n5ln759jvfbzqypk7wq0k2-source`


### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404160
