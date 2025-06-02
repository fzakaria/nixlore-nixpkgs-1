From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/console: console font overriden by later boot process
Date: Mon, 02 Jun 2025 04:53:21 +0000
Message-ID: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

On boot, the tty quickly changes from the compiled in kernel font to the separately specified font I have set in console.font, along with console.packages and more. However, later in the build process with quiet and splash disabled, the screen clears of all kernel messages, and the font resets to a different one that I have no idea where it comes from. This persists into the Display Manager, and other tty shells, and using setfont in the tty changes the font to the one I expect, and it is clearly a different font. 

Is there any reason this would be happening? Or any other config option I should look into that will be causing this.

### Steps to reproduce

My console config is as follows:
```nix
console = {
  earlySetup = true;
  font = "${pkgs.terminus_font}/share/consolefonts/ter-i28b.psf.gz";
  packages = [ pkgs.terminus_font ];
  keymap = "us";
};
```

This happens on both the zen and default kernel, and it also works without the early setup option. Simply reboot into a system with this config without the quiet and splash flags passed to the kernel and note the change in the logs as this happens.

### Expected behaviour

The console font config should not be overriden, and all tty's and tui display managers should respect the font choice

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I can't seem to find anything anywhere in the logs about the console or font that seems relevant. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250601.0d0bc64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/nfhd4av80pvzyikkpym3x1x2gk304fym-source`

### Notify maintainers

@9ary @K900 I can't find a meta.maintainers, but you two seem to be the most recent who worked on this module.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413128
