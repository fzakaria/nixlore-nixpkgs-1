From: "freerig" <freerig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bubblewrap: needs to be wrapped with PATH
Date: Sun, 15 Jun 2025 20:59:04 +0000
Message-ID: <417060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417060
X-GitHub-Login: freerig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Bubblewrap need some runtime package, that are only included in built dependencies. Bubblewrap needs a PATH wrapper

### Steps to reproduce

1. Execute `nix-shell -p bubblewrap`
2. In the new bash shell: `bwrap --ro-bind /nix /nix bash` (assuming you have bash, and you may bind other dirs if need, depending on the location of your symlinks)
3. Works as expected
4. Exit the bash shell and the nix shell to go back to the shell of the beginning
5. Now execute the newer version of nix-shell: `nix shell nixpkgs#bubblewrap` (enable the experimental feature first)
6. Execute the same command as in the 2nd step (`bwrap --ro-bind /nix /nix bash`)
7. Now it doesn't work: `bwrap: execvp bash: No such file or directory`

### Expected behaviour

Work with both `nix-shell` and `nix shell`

### Screenshots

_No response_

### Relevant log output

```console
~> nix-shell -p bubblewrap
[nix-shell:~]$ bwrap --ro-bind /nix /nix bash
bash-5.2$ echo "It works!"
It works!
bash-5.2$ exit
exit
[nix-shell:~]$ exit
exit




~> nix shell nixpkgs#bubblewrap
~> bwrap --ro-bind /nix /nix bash
bwrap: execvp bash: No such file or directory
~> echo "nope!"
nope!
~> exit
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417060
