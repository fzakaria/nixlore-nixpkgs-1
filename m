From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/emacs.service: Emacs daemon fails to start after latest update
Date: Thu, 01 May 2025 08:34:20 +0000
Message-ID: <403245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403245
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

## What is happening?
Emacs service consistently fails to start and enters an infinite restart loop. Evidence from `journalctl` is in the relevant section below.

Removing undo-tree from my config and doing a rebuild/restart did not resolve the problem. *EDIT*: making undo-tree part of my emacs package build rather than installing through init.el did, however, resolve the issue.

## Why is it happening?
~Old version of undo-tree being installed through get-package.~ This would not seem to be the root cause, see comment below. Closer inspection of the systemd logs suggests startup is timing out and that another emacs instance seems to be running.

## What is the impact?
This causes frequent CPU spikes but does not seem to prevent emacs from working.

### Steps to reproduce

The relevant parts of my [nixos config](https://gitlab.com/garry-cairns/nixos-config) are in configuration:


    # Install emacs
    services.emacs = {
      enable = true;
      install = true;
      defaultEditor = true;
      package = import ./emacs.nix { inherit pkgs; };
    };

and the [emacs.nix](https://gitlab.com/garry-cairns/nixos-config/-/blob/master/emacs.nix?ref_type=heads) being imported there.

This started after a rebuild today, with the last one being a couple of days ago. It's possible but unlikely it started before without my noticing.

### Expected behaviour

Emacs service starts without incident and my laptop fans don't switch on every few seconds.

### Screenshots

_No response_

### Relevant log output

```console
May 01 09:18:31 nixos systemd[1582]: emacs.service: Scheduled restart job, restart counter is at 53.
May 01 09:18:42 nixos bash[6088]: .emacs.d/elpa/undo-tree-0.7.5/undo-tree.el: Warning: Use keywords rather than deprecated positional arguments to ‘define-minor-mode’
May 01 09:18:51 nixos bash[6088]: You can use emacsclient to connect to that Emacs process.
May 01 09:18:52 nixos systemd[1582]: emacs.service: Main process exited, code=exited, status=1/FAILURE
May 01 09:18:52 nixos systemd[1582]: emacs.service: Failed with result 'exit-code'.
May 01 09:18:52 nixos systemd[1582]: emacs.service: Consumed 12.633s CPU time, 571.2M memory peak.
```


```console
May 01 15:28:01 nixos bash[1916]: Saving file /home/garry/nixos-config/dotfiles/init.el...
May 01 15:28:01 nixos bash[1916]: Wrote /home/garry/nixos-config/dotfiles/init.el
May 01 15:28:01 nixos bash[1916]: Turning on magit-auto-revert-mode...
May 01 15:28:01 nixos bash[1916]: Turning on magit-auto-revert-mode...done
May 01 15:28:01 nixos bash[1916]: Starting Emacs daemon.
May 01 15:28:01 nixos bash[1916]: Unable to start the daemon.
May 01 15:28:01 nixos bash[1916]: Another instance of Emacs is running the server, either as daemon or interactively.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.717534.b000159bba69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - channels(garry): `"unstable-21.05pre277486.f5e8bdd07d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403245
