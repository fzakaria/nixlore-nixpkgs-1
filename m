From: "66Leo66" <66Leo66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpsoffice: bold text rendering issue due to incompatiblility with newer freetype
Date: Sun, 07 Jan 2024 08:27:10 +0000
Message-ID: <279314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279314
X-GitHub-Login: 66Leo66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bold font rendered abnormally unless scaled large enough. (e.g. For font size 12, only normal after document scaled to 440%). I'm using wpsoffice chinese version.
Note that some font are not affected. On my machine Source Han Sans is rendered normally but Noto Sans is not.
WPS community members have located the issue related to freetype >2.13.0 (wpsoffice on nixpkgs is at 2.13.2), see additional context below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a document/slideshow/... in WPS Office.
2. Type in some text and set it bold.
3. Change to Noto Sans font and see how it "glitched".

### Expected behavior
Correct rendering of bold font.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/33322229/91a3b25b-5b30-4e60-bd33-6044afc7bd55)
![image](https://github.com/NixOS/nixpkgs/assets/33322229/86e71085-0993-49f0-8189-c0be0b1e485b)
Expected:
![image](https://github.com/NixOS/nixpkgs/assets/33322229/74bce3ae-770f-460a-ab04-3b9083a699dc)

### Additional context
[Community discussion in Chinese WPS forum.](https://home.wps.cn/topic/3137)
[An archlinux fix package on AUR](https://aur.archlinux.org/packages/freetype2-wps)
[Corresponding AUR PKGBUILD with some patches](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=freetype2-wps)

### Notify maintainers

@Ninlives @Th0rgal @wineee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20240105.c1be43e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279314
