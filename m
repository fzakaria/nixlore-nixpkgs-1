From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Mon, 22 Jul 2024 23:02:45 +0000
Message-ID: <329268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329268
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Exact same problem as  #19785, which was suppose to be resolved, but doesn't appear to be. This is with nix 24.05.

> On login, /nix/store/yw76cfca2rnhjm68zdf74sy9jwfv2rfy-set-environment:39: can't find terminal definition for xterm-termite is printed and the terminal is not fully functional. Rerunning the failed command, export TERM=$TERM, restores the terminal to full functionality despite TERMINFO_DIRS not having changed from the value it's set to earlier in that script.

When sshing in to an OSX box:

```console
$ ssh brmay@192.168.2.107
Last login: Tue Jul 23 08:45:27 2024 from 192.168.2.5
/nix/store/7dv6kgb6ajxfhnbgar6aas3z8a77j3px-set-environment:9: can't find terminal definition for alacritty
/nix/store/7dv6kgb6ajxfhnbgar6aas3z8a77j3px-set-environment:15: can't find terminal definition for alacritty
```

Supposedly adding `TERM=$TERM` to `.zshenv` should help, but I find I need to add a `sleep 1` first. I have no idea why this helps. Otherwise, I get the following messages:

```console
$ ssh brmay@192.168.2.107
Last login: Tue Jul 23 08:45:27 2024 from 192.168.2.5
/nix/store/7dv6kgb6ajxfhnbgar6aas3z8a77j3px-set-environment:9: can't find terminal definition for alacritty
/nix/store/7dv6kgb6ajxfhnbgar6aas3z8a77j3px-set-environment:15: can't find terminal definition for alacritty
/Users/brmay/.zshenv.local:6: can't find terminal definition for alacritty
```

With the following hack referenced from my `.zshenv` it seems to work (although is noisy still):

```zsh
if test "$TERM" = "alacritty";
then
  # work around https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-312252923
  #export TERMINFO="/Users/brmay/.nix-profile/share/terminfo"
  sleep 1
  export TERM="$TERM"
fi
export LANG=en_AU.UTF-8
```

(Setting LANG also seems to be important, otherwise LANG="" by default over ssh and not configured to use UTF-8)

### Steps To Reproduce

Steps to reproduce the behavior:
1. On OSX box with nix set zsh to be default shell.
2. Ssh into that account from another box.
3. Observe results.

### Expected behavior

zsh should be able to load the terminfo definitions at soon as `$TERMINFO_DIRS` is configured correctly.

### Additional context

The destination box is OSX, but I suspect this would happen in any situation where the destination box is not nixos.

### Notify maintainers

@pSub @artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Of remote osx box:

```console
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/gkgm1xi2linhkm9zf0ili8i0d3nvbxpv-DarwinTools-1
  /nix/store/gwxwlbb8fs84afdr00j3psymx7n3c8px-nix-info
copying path '/nix/store/gkgm1xi2linhkm9zf0ili8i0d3nvbxpv-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/gwxwlbb8fs84afdr00j3psymx7n3c8px-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329268
