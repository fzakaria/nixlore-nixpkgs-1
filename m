From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backported user takeover fix breaks Guix
Date: Sun, 03 Nov 2024 19:23:51 +0000
Message-ID: <353471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353471
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/351655 seems to break Guix for me. I’m getting
```
error: getting attributes of path `/gnu/store/<item>': No such file or directory
```
when doing any build.
```
[root@hal:~]# guix pull                                                                    
Updating channel 'guix' from Git repository at 'https://git.savannah.gnu.org/git/guix.git'...
Building from this channel:
  guix      https://git.savannah.gnu.org/git/guix.git   002df8a
substitute: updating substitutes from 'https://ci.guix.gnu.org'... 100.0%
substitute: updating substitutes from 'https://ci.guix.gnu.org'... 100.0%
substitute: updating substitutes from 'https://ci.guix.gnu.org'... 100.0%
building /gnu/store/gckg4by3ppkvcdm7ixj60x6j97ycwwsw-module-import.drv...
guix pull: error: getting attributes of path `/gnu/store/6a107jafggdgyrhs7bk6vy9618gigwl4-module-import': No such file or directory
[root@hal:~]# ls -l /gnu/store/6a107jafggdgyrhs7bk6vy9618gigwl4-module-import.lock 
-rw------- 1 root root 0 Nov  3 11:54 /gnu/store/6a107jafggdgyrhs7bk6vy9618gigwl4-module-import.lock

```
Tried `guix gc --verify` and `guix gc --delete /gnu/store/<item>` and `guix gc --delete /gnu/store/<item>.lock`, but the error persists.

The breakage occurs for me on both nixos-unstable and 24.05 (which also has the backported fix). Rolling back to my previous 24.05 pin works. Removing just the new patch also works on nixos-unstable:
```nix
    services.guix = {
      enable = true;
      package = pkgs.guix.overrideAttrs (finalAttrs: prevAttrs: {
        patches = [
          (pkgs.fetchpatch {
            name = "CVE-2024-27297_1.patch";
            url =
              "https://git.savannah.gnu.org/cgit/guix.git/patch/?id=8f4ffb3fae133bb21d7991e97c2f19a7108b1143";
            hash = "sha256-xKo1h2uckC2pYHt+memekagfL6dWcF8gOnTOOW/wJUU=";
          })
          (pkgs.fetchpatch {
            name = "CVE-2024-27297_2.patch";
            url =
              "https://git.savannah.gnu.org/cgit/guix.git/patch/?id=ff1251de0bc327ec478fc66a562430fbf35aef42";
            hash = "sha256-f4KWDVrvO/oI+4SCUHU5GandkGtHrlaM1BWygM/Qlao=";
          })
        ];
      });
      extraArgs = [
        "--substitute-urls=https://ci.guix.gnu.org https://bordeaux.guix.gnu.org https://substitutes.nonguix.org"
      ];
    };
```
Not a good workaround given the patch is security-related.

@cafkafk can you reproduce?

I don’t know what the issue is, but if there are a lot of other changes to the Guix daemon code between 1.4.0 and master, maybe the backport is less trivial. I was thinking we could just ship an untagged Guix version if that is the case, but there aren’t release tarballs available so that would mean a bunch of changes to the package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the Guix NixOS module from `nixos-unstable` 7ffd9ae656aec493492b44d0ddfb28e79a1ea25d
2. Do anything that triggers a build without available substitutes

### Notify maintainers

@cafkafk
@wegank
@foo-dogsquared

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353471
