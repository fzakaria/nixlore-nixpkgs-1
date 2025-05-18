From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/transmission: can't execute any of the script-torrent-* scripts.
Date: Sun, 18 May 2025 08:08:33 +0000
Message-ID: <408283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408283
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Specifying both `script-torrent-done-enabled` and `script-torrent-done-filename` leads to an error `WRN nixos-minimal-24.11.717984.ba8b70ee098b-x86_64-linux.iso Couldn't call script '/nix/store/512jkhna71jq91qi68b1ypk512z0s3cy-transmission-notify-complete': Child process setup failed: Permission denied (13) (13) (torrent.cc:470)`

I checked the nixos module and couldn't figure out the issue myself. Also there are no special configuration for other scripts like `script-torrent-added-enabled` and others specified in the [docs](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md#misc).

### Steps to reproduce

Create a script like that:
```
notifyComplete = pkgs.writeShellScriptBin "transmission-notify-complete" ''
  ${lib.getExe pkgs.curl} https://example.com/download -d "Complete: $TR_TORRENT_NAME"
'';
```

And use it in `settings.script-torrent-done-filename`.

### Expected behaviour

Script executing and sending HTTP POST message.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408283
