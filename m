From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `steam`: Steam doesn't work with gamemode
Date: Wed, 12 Mar 2025 02:25:52 +0000
Message-ID: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Running a steam game under gamemode doesn't work as expected.

The gamemode library isn't found and the wrapped game isn't configured as expected

[A reddit post](https://old.reddit.com/r/NixOS/comments/15vlcvj/steam_not_working_with_gamemode/kgiwp2x/) describes this fix that I'll verify soon,


```nix
programs = {
  steam = {
    package = pkgs.steam.override {
      extraPkgs = (pkgs: with pkgs; [
        gamemode  # Conditionally when `programs.gamemode.enable` is set.
      ]);
    };
  };
};
```


I'm thinking we should include this as the error is kind of unexpected.

### Steps to reproduce

- Running to run a steam game within gamemode using `gamemoderun %command%` as the commandline.
- Find error logs in `journalctl --boot '0' --identifier 'steam'` saying gamemode dynamic libraries not being found.

### Expected behaviour

No such errors appear and the gamemode configuration is applied to the wrapped game.

### Screenshots

_No response_

### Relevant log output

```console
Mar 11 22:43:29 $MACHINE steam[38384]: gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4-cachyos, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`

(`nix-info` seems to hang here)

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/389142
