From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_Amiberry_5.7.4_=E2=86=92_7.0.4?=
Date: Sun, 09 Feb 2025 15:07:56 +0000
Message-ID: <380650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380650
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Package name

Amiberry

### Upstream version

7.0.4

### Nixpkgs version

5.7.4

### Changelog

https://github.com/BlitterStudio/amiberry/releases

### Notify maintainers

Michael Smith (https://github.com/michaelshmitty) <[shmitty@protonmail.com]>
---
New release 7.0.4. List of improvements is very long, please see release link.
I've managed to get it working and created module using your's nixpkgs: https://github.com/thomX75/nixos-modules/blob/main/Build-From-Git/amiberry-git.nix

Suggested changes in the package:
```
22c22
<   version = "5.7.4";
---
>   version = "7.0.4";
28c28
<     hash = "sha256-EOoVJYefX2pQ2Zz9bLD1RS47u/+7ZWTMwZYha0juF64=";
---
>     hash = "sha256-d4ys305+zlKb912B30UEoAm8eoou8IZNhfqi13WvuKQ=";
37a38
>     enet
54c55
<   # https://github.com/BlitterStudio/amiberry/wiki/FAQ#q-where-does-amiberry-look-for-its-files-can-i-change-that
---
>   # https://github.com/BlitterStudio/amiberry/wiki/Amiberry-directories
66c67
<     cp -r abr data $out/
---
>     cp -r data $out/
69,83c70,71
<       --set-default AMIBERRY_DATA_DIR $out \
<       --run 'AMIBERRY_HOME_DIR="$HOME/.amiberry"' \
<       --run 'mkdir -p \
<         $AMIBERRY_HOME_DIR/kickstarts \
<         $AMIBERRY_HOME_DIR/conf \
<         $AMIBERRY_HOME_DIR/nvram \
<         $AMIBERRY_HOME_DIR/plugins \
<         $AMIBERRY_HOME_DIR/screenshots \
<         $AMIBERRY_HOME_DIR/savestates \
<         $AMIBERRY_HOME_DIR/controllers \
<         $AMIBERRY_HOME_DIR/whdboot \
<         $AMIBERRY_HOME_DIR/lha \
<         $AMIBERRY_HOME_DIR/floppies \
<         $AMIBERRY_HOME_DIR/cdroms \
<         $AMIBERRY_HOME_DIR/harddrives'
---
>       --set-default AMIBERRY_DATA_DIR $out/data/ \
>       --run 'mkdir -p $HOME/Amiberry'  

```
Also I would completely drop ```--run 'mkdir -p $HOME/Amiberry'``` line as Amiberry creates folder and sub-folders automatically.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

:+1:
[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380650
